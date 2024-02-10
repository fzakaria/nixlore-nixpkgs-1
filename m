From: "Elfahor" <Elfahor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ombi: add baseUrl option
Date: Sat, 10 Feb 2024 17:16:48 +0000
Message-ID: <284311.rc1485204168@nixpkgs.nixlore.dev>
In-Reply-To: <284311.rc1479341856@nixpkgs.nixlore.dev>
References: <284311@nixpkgs.nixlore.dev> <284311.rc1479341856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284311#discussion_r1485204168
X-GitHub-Login: Elfahor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
> @@ -59,7 +65,7 @@ in {
>          Type = "simple";
>          User = cfg.user;
>          Group = cfg.group;
> -        ExecStart = "${pkgs.ombi}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}'";
> +        ExecStart = "${pkgs.ombi}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}' --baseurl ${cfg.baseUrl}";

Done in [883d86f](https://github.com/NixOS/nixpkgs/pull/284311/commits/883d86fefaa8833e220bb0a9ebc4a41e05c79c26)
