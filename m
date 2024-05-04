From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.11.0 -> 2.11.3
Date: Sat, 04 May 2024 15:32:58 +0000
Message-ID: <309042.rc1590006879@nixpkgs.nixlore.dev>
In-Reply-To: <309042.patch.b413c925a0fd@nixpkgs.nixlore.dev>
References: <309042@nixpkgs.nixlore.dev> <309042.patch.b413c925a0fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309042#discussion_r1590006879
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -67,6 +68,7 @@ stdenv'.mkDerivation (finalAttrs: {
>    buildInputs = [
>      chafa
>      imagemagick_light
> +    libdrm

move below to stdenv.isLinux

Only used for linux detection: https://github.com/search?q=repo%3Afastfetch-cli%2Ffastfetch+libdrm&type=code
