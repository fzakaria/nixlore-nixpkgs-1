From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.mimeConstruct: add passthru.binlore
Date: Fri, 27 Sep 2024 19:57:13 +0000
Message-ID: <332103.rc1779090498@nixpkgs.nixlore.dev>
In-Reply-To: <332103.rc1778861791@nixpkgs.nixlore.dev>
References: <332103@nixpkgs.nixlore.dev> <332103.rc1778861791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332103#discussion_r1779090498
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -8,7 +8,7 @@
>  { config
>  , stdenv, lib, buildPackages, pkgs, darwin
>  , fetchurl, fetchpatch, fetchFromGitHub, fetchFromGitLab
> -, perl, shortenPerlShebang
> +, perl, shortenPerlShebang, binlore

That makes sense. I just pushed a new version that uses `pkgs.binlore` instead.
