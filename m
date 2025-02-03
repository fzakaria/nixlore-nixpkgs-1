From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.manga-ocr: fix definition
Date: Mon, 03 Feb 2025 21:09:34 +0000
Message-ID: <379092.rc1940026862@nixpkgs.nixlore.dev>
In-Reply-To: <379092.rc1939702220@nixpkgs.nixlore.dev>
References: <379092@nixpkgs.nixlore.dev> <379092.rc1939702220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379092#discussion_r1940026862
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manga-ocr/default.nix b/pkgs/development/python-modules/manga-ocr/default.nix
> @@ -1,15 +1,25 @@
>  {
>    lib,
>    fetchFromGitHub,
> -  python3Packages,

I like the idea! Same for `python3`.
