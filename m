From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: kwallet: add the `forceRun` option
Date: Wed, 31 Jul 2024 12:58:31 +0000
Message-ID: <331278.rc1698466936@nixpkgs.nixlore.dev>
In-Reply-To: <331278.patch.40748533919f@nixpkgs.nixlore.dev>
References: <331278@nixpkgs.nixlore.dev> <331278.patch.40748533919f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331278#discussion_r1698466936
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -489,6 +489,20 @@ let
>          package = mkPackageOption pkgs.plasma5Packages "kwallet-pam" {
>            pkgsText = "pkgs.plasma5Packages";
>          };
> +
> +        ttyUnlock = mkOption {

I'd use `mkEnableOption` here
