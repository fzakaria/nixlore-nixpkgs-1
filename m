From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zabbixWeb: Add nginx as webserver, add zabbix 6.4
Date: Sun, 09 Jun 2024 16:05:02 +0000
Message-ID: <318285.c2156674173@nixpkgs.nixlore.dev>
In-Reply-To: <318285@nixpkgs.nixlore.dev>
References: <318285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318285#issuecomment-2156674173
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 318285` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- nixos-install-tools

8 packages built:

- zabbix64.agent
- zabbix64.agent2
- zabbix64.proxy-mysql
- zabbix64.proxy-pgsql
- zabbix64.proxy-sqlite
- zabbix64.server
- zabbix64.server-mysql
- zabbix64.web

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

zabbix64.server:

got build log for '/nix/store/gql44kl8x3pa305wax85am7cmrc4gblk-zabbix-server-6.4.15' from 'daemon'
When evaluating attribute ‘zabbix64.server’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './aclocal.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/times.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/zlib.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libssh2.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libgnutls.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libopenssl.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libcurl.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/pcre.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/resolv.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/ax_lib_oracle_oci.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libssh.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libevent.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/openipmi.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/iconv.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libunixodbc.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/netsnmp.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libmodbus.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/ldap.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/pthread.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/ax_lib_sqlite3.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/ax_lib_postgresql.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/check_enum.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/pcre2.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/ax_lib_mysql.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

zabbix64.server-mysql:

got build log for '/nix/store/svzijp0nls6qvp5x8fwk3yrg7x9g7qyh-zabbix-server-6.4.15' from 'daemon'
When evaluating attribute ‘zabbix64.server-mysql’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './aclocal.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/times.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/zlib.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libssh2.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libgnutls.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libopenssl.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libcurl.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/pcre.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/resolv.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/ax_lib_oracle_oci.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libssh.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libevent.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/openipmi.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/iconv.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libunixodbc.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/netsnmp.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/libmodbus.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/ldap.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/pthread.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/ax_lib_sqlite3.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/ax_lib_postgresql.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/check_enum.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/pcre2.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern test\ -x\ \"\$PKG_CONFIG\" doesn't match anything in file './m4/ax_lib_mysql.m4'
Near pkgs/servers/monitoring/zabbix/server.nix:91:
```
   |
91 |         description = "An enterprise-class open source distributed monitoring solution";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
