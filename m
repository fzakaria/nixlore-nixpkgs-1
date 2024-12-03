From: "travgm" <travgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dclock: init at 0.1.0
Date: Tue, 03 Dec 2024 22:57:30 +0000
Message-ID: <361576.rc1868469984@nixpkgs.nixlore.dev>
In-Reply-To: <361576.rc1868461983@nixpkgs.nixlore.dev>
References: <361576@nixpkgs.nixlore.dev> <361576.rc1868461983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361576#discussion_r1868469984
X-GitHub-Login: travgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dclock/default.nix b/pkgs/applications/misc/dclock/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub, haskellPackages }:
> +
> +with lib;

Removed in most recent update
