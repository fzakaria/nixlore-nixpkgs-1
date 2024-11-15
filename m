From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shairport-sync: add package option
Date: Fri, 15 Nov 2024 12:47:36 +0000
Message-ID: <355985.rc1843711761@nixpkgs.nixlore.dev>
In-Reply-To: <355985.rc1843365993@nixpkgs.nixlore.dev>
References: <355985@nixpkgs.nixlore.dev> <355985.rc1843365993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355985#discussion_r1843711761
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -100,12 +102,12 @@ in
>          serviceConfig = {
>            User = cfg.user;
>            Group = cfg.group;
> -          ExecStart = "${pkgs.shairport-sync}/bin/shairport-sync ${cfg.arguments}";
> +          ExecStart = "${cfg.package}/bin/shairport-sync ${cfg.arguments}";

Great to know, thank you! Updated.
