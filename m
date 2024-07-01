From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zabbixWeb: Add nginx as webserver, add zabbix 6.4
Date: Mon, 01 Jul 2024 13:35:20 +0000
Message-ID: <318285.rc1661069153@nixpkgs.nixlore.dev>
In-Reply-To: <318285.patch.bb8a4831e557@nixpkgs.nixlore.dev>
References: <318285@nixpkgs.nixlore.dev> <318285.patch.bb8a4831e557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318285#discussion_r1661069153
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
> @@ -1,4 +1,9 @@
>  generic: {
> +  v64 = generic {

usually we don't like packaging non LTS versions of `zabbix` because their lifespan is so short and expires before our (NixOS) next release... but in this case it looks like EOL isn't until december.... who is going to remember to clean this version up in december?

what is the motivation to add this and the plan to clean it up?
