From: "wangxiaoerYah" <wangxiaoerYah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Thu, 09 May 2024 06:13:37 +0000
Message-ID: <310156.rc1595011837@nixpkgs.nixlore.dev>
In-Reply-To: <310156.rc1594949818@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.rc1594949818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1595011837
X-GitHub-Login: wangxiaoerYah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,61 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, makeWrapper
> +, temurin-jre-bin

I actually want to use the smallest version, I have tried jre_mini but it doesn't come with spring.
I will try again with openjdk.
