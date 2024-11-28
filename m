From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ch9344: 2.0 -> 0-unstable-2024-11-15
Date: Thu, 28 Nov 2024 13:10:58 +0000
Message-ID: <354536.rc1862173855@nixpkgs.nixlore.dev>
In-Reply-To: <354536.rc1853966859@nixpkgs.nixlore.dev>
References: <354536@nixpkgs.nixlore.dev> <354536.rc1853966859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354536#discussion_r1862173855
X-GitHub-Login: blitz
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

I also independently figured out that their Github is a better source than their release zips. The URL for the release zips stays the same but the content is updated when they have a new release.
