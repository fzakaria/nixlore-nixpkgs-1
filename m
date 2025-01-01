From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] koreader: 2024.04 -> 2024.11
Date: Wed, 01 Jan 2025 19:00:42 +0000
Message-ID: <369682.rc1900446921@nixpkgs.nixlore.dev>
In-Reply-To: <369682.patch.12497d2a5845@nixpkgs.nixlore.dev>
References: <369682@nixpkgs.nixlore.dev> <369682.patch.12497d2a5845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369682#discussion_r1900446921
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koreader/package.nix b/pkgs/by-name/ko/koreader/package.nix
> @@ -31,7 +32,7 @@ stdenv.mkDerivation rec {
>        };
>        x86_64-linux = fetchurl {
>          url = "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
> -        hash = "sha256-hqJRZDZqzPNLK/8Bb+Oay70JqKAMKB0Epbbzeu5npLw=";
> +        hash = "sha256-ibehFrOcJqhM+CMAcHDn3Xwy6CueB8kdnoYMMDe/2Js=";

It seems wrong that only the x86_64-linux hash has been updated, but not the other hashes.
