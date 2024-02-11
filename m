From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-plane: init at 0.1.0-beta.5
Date: Sun, 11 Feb 2024 13:11:21 +0000
Message-ID: <284804.rc1485592294@nixpkgs.nixlore.dev>
In-Reply-To: <284804.rc1481978774@nixpkgs.nixlore.dev>
References: <284804@nixpkgs.nixlore.dev> <284804.rc1481978774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284804#discussion_r1485592294
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paper-plane/tdlib.nix b/pkgs/by-name/pa/paper-plane/tdlib.nix
> @@ -0,0 +1,40 @@
> +{ fetchFromGitHub, gperf, openssl, readline, zlib, cmake, lib, stdenv }:

I have changed to overrideAttrs, but if the build fails because the original package modifies the build script someday, I will not try to maintain this solution.
