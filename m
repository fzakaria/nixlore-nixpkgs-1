From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zabbix-agent2-plugin-postgresql: 6.4.14 -> 6.4.15
Date: Tue, 11 Jun 2024 11:22:35 +0000
Message-ID: <319025.c2160497288@nixpkgs.nixlore.dev>
In-Reply-To: <319025@nixpkgs.nixlore.dev>
References: <319025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319025#issuecomment-2160497288
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 319025` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- zabbix-agent2-plugin-postgresql

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

zabbix-agent2-plugin-postgresql:

got build log for '/nix/store/bdqwbl7spva3v2iyaagqsy35n468q889-zabbix-agent2-plugin-postgresql-6.4.15' from 'daemon'
When evaluating attribute ‘zabbix-agent2-plugin-postgresql’:
warning: unused-argument
Unused argument: `pkg-config`.
Near pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix:1:33:
```
  |
1 | { lib, buildGoModule, fetchurl, pkg-config }:
  |                                 ^
```
