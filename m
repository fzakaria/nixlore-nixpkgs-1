From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.walrus: fix python 3.12 build
Date: Sun, 19 May 2024 08:59:58 +0000
Message-ID: <312546.rc1605985001@nixpkgs.nixlore.dev>
In-Reply-To: <312546.patch.317e40837c11@nixpkgs.nixlore.dev>
References: <312546@nixpkgs.nixlore.dev> <312546.patch.317e40837c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312546#discussion_r1605985001
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
> @@ -1,4 +1,5 @@
>  { lib
> +, stdenv

Why this change?
