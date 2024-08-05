From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastfetch: 2.20.0 -> 2.21.0
Date: Mon, 05 Aug 2024 21:14:44 +0000
Message-ID: <332464.rc1704638729@nixpkgs.nixlore.dev>
In-Reply-To: <332464.rc1704224748@nixpkgs.nixlore.dev>
References: <332464@nixpkgs.nixlore.dev> <332464.rc1704224748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332464#discussion_r1704638729
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -162,8 +171,12 @@ stdenv'.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Like neofetch, but much faster because written in C";
>      homepage = "https://github.com/fastfetch-cli/fastfetch";
> +    changelog = "https://github.com/fastfetch-cli/fastfetch/releases/tag/${finalAttrs.version}";

yeah it's not really a big deal.
