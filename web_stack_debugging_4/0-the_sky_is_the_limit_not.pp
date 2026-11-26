# Increases the open-file limit of Nginx so it can handle many requests at once
exec { 'fix--for-nginx':
  command => 'sed -i "s/15/4096/" /etc/default/nginx',
  path    => '/usr/local/bin/:/bin/'
}

exec { 'nginx-restart':
  command => 'service nginx restart',
  path    => '/etc/init.d/:/usr/sbin/:/usr/bin/:/sbin/:/bin/',
  require => Exec['fix--for-nginx']
}
