From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `mkPackageOption`
Date: Mon, 04 Dec 2023 20:05:52 +0000
Message-ID: <261702.rc1414429619@nixpkgs.nixlore.dev>
In-Reply-To: <261702.patch.0a37316d6cfe@nixpkgs.nixlore.dev>
References: <261702@nixpkgs.nixlore.dev> <261702.patch.0a37316d6cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261702#discussion_r1414429619
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -102,12 +102,7 @@ in
> [...]
>  
> -      package = mkOption {
> -        type = types.package;
> -        default = pkgs.mattermost;
> -        defaultText = lib.literalExpression "pkgs.mattermost";
> -        description = lib.mdDoc "Mattermost derivation to use.";
> -      };
> +      package = mkPackageOption pkgs "mattermostl" { };

Typo in `mattermost`
