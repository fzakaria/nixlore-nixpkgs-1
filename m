From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ch9344: 2.0 -> 0-unstable-2024-11-15
Date: Thu, 28 Nov 2024 11:48:56 +0000
Message-ID: <354536.rc1862039387@nixpkgs.nixlore.dev>
In-Reply-To: <354536.rc1861647524@nixpkgs.nixlore.dev>
References: <354536@nixpkgs.nixlore.dev> <354536.rc1861647524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354536#discussion_r1862039387
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ch9344/default.nix b/pkgs/os-specific/linux/ch9344/default.nix
> @@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {

Header file appears to be [GPL v2 only](https://github.com/WCHSoftGroup/ch9344ser_linux/blob/main/driver/ch9344.h#L1). So the whole package should be the lowest common denominator no?
