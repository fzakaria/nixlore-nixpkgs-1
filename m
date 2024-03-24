From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] redmine: Rework module and update package
Date: Sun, 24 Mar 2024 23:33:58 +0000
Message-ID: <298740.rc1536937334@nixpkgs.nixlore.dev>
In-Reply-To: <298740.patch.187a5f88dc3f@nixpkgs.nixlore.dev>
References: <298740@nixpkgs.nixlore.dev> <298740.patch.187a5f88dc3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298740#discussion_r1536937334
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redmine/package.nix b/pkgs/by-name/re/redmine/package.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchurl, bundlerEnv, ruby, defaultGemConfig, makeWrapper, nixosTests }:

While you are at it, please remove the unused import for defaultGemConfig.
