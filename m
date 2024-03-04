From: "Lilacious" <Lilacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-catppuccin: Init at 2022-10-05
Date: Mon, 04 Mar 2024 14:00:09 +0000
Message-ID: <267341.rc1511205285@nixpkgs.nixlore.dev>
In-Reply-To: <267341.rc1510722869@nixpkgs.nixlore.dev>
References: <267341@nixpkgs.nixlore.dev> <267341.rc1510722869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267341#discussion_r1511205285
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-catppuccin/package.nix b/pkgs/by-name/fc/fcitx5-catppuccin/package.nix
> @@ -0,0 +1,34 @@
> +{ stdenvNoCC
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "fcitx5-catppuccin";

Thank you for your review!
