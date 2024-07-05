From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zabbixWeb: Add nginx as webserver, add zabbix 6.4
Date: Fri, 05 Jul 2024 12:59:11 +0000
Message-ID: <318285.rc1666780270@nixpkgs.nixlore.dev>
In-Reply-To: <318285.rc1661069153@nixpkgs.nixlore.dev>
References: <318285@nixpkgs.nixlore.dev> <318285.rc1661069153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318285#discussion_r1666780270
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
> @@ -1,4 +1,9 @@
>  generic: {
> +  v64 = generic {

> If needed, I will remove it, once its EOL

ok, please be sure to - thanks!
