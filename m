From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-plane: init at 0.1.0-beta.5
Date: Thu, 08 Feb 2024 04:24:47 +0000
Message-ID: <284804.rc1482395983@nixpkgs.nixlore.dev>
In-Reply-To: <284804.rc1481978774@nixpkgs.nixlore.dev>
References: <284804@nixpkgs.nixlore.dev> <284804.rc1481978774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284804#discussion_r1482395983
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paper-plane/tdlib.nix b/pkgs/by-name/pa/paper-plane/tdlib.nix
> @@ -0,0 +1,40 @@
> +{ fetchFromGitHub, gperf, openssl, readline, zlib, cmake, lib, stdenv }:

The dependencies of the new version are not necessarily related to the dependencies of the old version. If we need to reuse these dependencies, more problems may be introduced. Likewise, meta.licenses are not necessarily consistent.
