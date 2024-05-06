From: "afresquet" <afresquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Mon, 06 May 2024 10:29:28 +0000
Message-ID: <308854.rc1590817739@nixpkgs.nixlore.dev>
In-Reply-To: <308854.rc1590813541@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev> <308854.rc1590813541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#discussion_r1590817739
X-GitHub-Login: afresquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creality-print/package.nix b/pkgs/by-name/cr/creality-print/package.nix
> @@ -0,0 +1,70 @@
> +{ lib
> +, stdenv
> +, undmg
> +, fetchurl
> +, makeDesktopItem
> +, appimageTools
> +,
> +}:

oh, I have that as my default formatter, I was running `nixpkgs-fmt` because I thought that's what it's used for nixpkgs, I'll fix that right up
