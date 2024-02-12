From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: 1.6.4 -> 1.6.5, opensnitch-ui: 1.6.4 -> 1.6.5
Date: Mon, 12 Feb 2024 10:52:29 +0000
Message-ID: <276468.rc1486016682@nixpkgs.nixlore.dev>
In-Reply-To: <276468.rc1485674931@nixpkgs.nixlore.dev>
References: <276468@nixpkgs.nixlore.dev> <276468.rc1485674931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276468#discussion_r1486016682
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensnitch/go.mod b/pkgs/by-name/op/opensnitch/go.mod
> @@ -1,19 +1,19 @@
>  module github.com/evilsocket/opensnitch/daemon

Without it I get this error:
```
       > go: downloading github.com/BurntSushi/toml v0.4.1
       > go: downloading golang.org/x/xerrors v0.0.0-20200804184101-5ec99f83aff1
       > go: downloading golang.org/x/mod v0.5.1
       > go: github.com/evilsocket/opensnitch/daemon/firewall/nftables/nftest: package github.com/evilsocket/opensnitch/daemon/firewall/nftables/nftest imports github.com/vishvananda/netns from implicitly required module; to add missing requirements, run:
       >       go get github.com/vishvananda/netns@v0.0.0-20200728191858-db3c7e526aae
```
