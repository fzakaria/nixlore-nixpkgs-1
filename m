From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rehex: 0.63.0 -> 0.63.2
Date: Sun, 13 Jul 2025 18:54:56 +0000
Message-ID: <424869.rc2203493538@nixpkgs.nixlore.dev>
In-Reply-To: <424869.patch.30ffb1e7c883@nixpkgs.nixlore.dev>
References: <424869@nixpkgs.nixlore.dev> <424869.patch.30ffb1e7c883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424869#discussion_r2203493538
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rehex/package.nix b/pkgs/by-name/re/rehex/package.nix
> @@ -47,6 +42,7 @@ stdenv.mkDerivation rec {
>        capstone
>        jansson
>        libunistring
> +      wrapGAppsHook3

`wrapGAppsHook3` should go to `nativeBuildInputs`. Looks good otherwise.
