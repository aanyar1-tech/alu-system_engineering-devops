# Configure SSH client to use ~/.ssh/school and disable password authentication

file_line { 'Turn off passwd auth':
  ensure => present,
  path   => '/etc/ssh/ssh_config',
  line   => '    PasswordAuthentication no',
  match  => '^\s*#?\s*PasswordAuthentication\s+',
}

file_line { 'Declare identity file':
  ensure => present,
  path   => '/etc/ssh/ssh_config',
  line   => '    IdentityFile ~/.ssh/school',
  match  => '^\s*#?\s*IdentityFile\s+~/.ssh/school',
}
