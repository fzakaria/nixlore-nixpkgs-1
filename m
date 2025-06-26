From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kbd: split man & scripts outputs
Date: Thu, 26 Jun 2025 06:25:31 +0000
Message-ID: <417804.rc2168245198@nixpkgs.nixlore.dev>
In-Reply-To: <417804.rc2167134701@nixpkgs.nixlore.dev>
References: <417804@nixpkgs.nixlore.dev> <417804.rc2167134701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417804#discussion_r2168245198
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -31,6 +32,8 @@ stdenv.mkDerivation rec {
>      "out"
>      "vlock"
>      "dev"
> +    "unicodeScripts"

> Having a consistently named output for scripts seems much better to me.

Nice thinking! I agree and changed the name of the output.
