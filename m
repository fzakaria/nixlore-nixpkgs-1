From: "javaes" <javaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.walrus: fix python 3.12 build
Date: Tue, 21 May 2024 08:06:34 +0000
Message-ID: <312546.rc1607842417@nixpkgs.nixlore.dev>
In-Reply-To: <312546.rc1605985001@nixpkgs.nixlore.dev>
References: <312546@nixpkgs.nixlore.dev> <312546.rc1605985001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312546#discussion_r1607842417
X-GitHub-Login: javaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
> @@ -1,4 +1,5 @@
>  { lib
> +, stdenv

It was a leftover from an in between state.
