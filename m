From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: drop unzip
Date: Fri, 12 Jan 2024 19:56:46 +0000
Message-ID: <279934.rc1450873918@nixpkgs.nixlore.dev>
In-Reply-To: <279934.rc1450786582@nixpkgs.nixlore.dev>
References: <279934@nixpkgs.nixlore.dev> <279934.rc1450786582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279934#discussion_r1450873918
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -5,7 +5,7 @@
>  # (e.g. due to minor changes in the compression algorithm, or changes
>  # in timestamps).
>  
> -{ lib, fetchurl, unzip, glibcLocalesUtf8 }:
> +{ lib, fetchurl, unpackZip ? true, unzip, glibcLocalesUtf8 }:

Renamed.
