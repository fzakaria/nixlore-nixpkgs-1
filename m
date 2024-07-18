From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 16.0.0 -> 17.0.0
Date: Thu, 18 Jul 2024 19:27:40 +0000
Message-ID: <328203.rc1683373305@nixpkgs.nixlore.dev>
In-Reply-To: <328203.patch.3666c4592b9f@nixpkgs.nixlore.dev>
References: <328203@nixpkgs.nixlore.dev> <328203.patch.3666c4592b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328203#discussion_r1683373305
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
> @@ -80,14 +80,16 @@ let
> [...]
>    pname = "arrow-cpp";
> -  version = "16.0.0";
> +  version = "17.0.0";
>  
> -  src = fetchurl {
> -    url = "mirror://apache/arrow/arrow-${finalAttrs.version}/apache-arrow-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-n0BRrpRzyXmR2a+AHi+UrjRVBncZyn+QuBN/nppwC40=";
> +  src = fetchFromGitHub {

Tarballs are better because they get backed up to tarballs.nixos.org
