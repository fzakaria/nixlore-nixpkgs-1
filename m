From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastfetch: 2.20.0 -> 2.21.0
Date: Mon, 05 Aug 2024 14:12:23 +0000
Message-ID: <332464.rc1704186918@nixpkgs.nixlore.dev>
In-Reply-To: <332464.patch.ca9a18769fe9@nixpkgs.nixlore.dev>
References: <332464@nixpkgs.nixlore.dev> <332464.patch.ca9a18769fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332464#discussion_r1704186918
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -162,8 +169,12 @@ stdenv'.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Like neofetch, but much faster because written in C";
>      homepage = "https://github.com/fastfetch-cli/fastfetch";
> +    changelog = "https://github.com/fastfetch-cli/fastfetch/releases/tag/${finalAttrs.version}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ khaneliman ];
> +    maintainers = with lib.maintainers; [
> +      luftmensch-luftmensch

fastfetch: add luftmensch-luftmensch maintainer.

We should be able to revert a package version or formatting commit without removing a maintainer.
