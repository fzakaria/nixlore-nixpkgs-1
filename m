From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ch9344: 2.0 -> 0-unstable-2024-11-15
Date: Mon, 25 Nov 2024 15:37:17 +0000
Message-ID: <354536.rc1856832332@nixpkgs.nixlore.dev>
In-Reply-To: <354536.rc1853966859@nixpkgs.nixlore.dev>
References: <354536@nixpkgs.nixlore.dev> <354536.rc1853966859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354536#discussion_r1856832332
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ch9344/default.nix b/pkgs/os-specific/linux/ch9344/default.nix
> @@ -2,16 +2,15 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "ch9344";
> -  version = "2.0";
> +  version = "2.1";
>  
>    src = fetchzip {
>      name = "CH9344SER_LINUX.zip";
>      url = "https://www.wch.cn/downloads/file/386.html#CH9344SER_LINUX.zip";

Currently tracking WCH's GitHub instead. Unfortunately, as the versioning is a mess (mentioned in the commit message), package is now treated as having no upstream versioning.
