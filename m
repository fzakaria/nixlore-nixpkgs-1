From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmm: 8.2.0 -> 8.3.0
Date: Tue, 17 Jun 2025 11:14:16 +0000
Message-ID: <417464.rc2151998348@nixpkgs.nixlore.dev>
In-Reply-To: <417464.rc2151893823@nixpkgs.nixlore.dev>
References: <417464@nixpkgs.nixlore.dev> <417464.rc2151893823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417464#discussion_r2151998348
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmm/package.nix b/pkgs/by-name/op/openmm/package.nix
> @@ -20,13 +20,13 @@
>  
>  stdenv.mkDerivation rec {

General comment here: I think such things could be done in fixed in a tree-wide change effort (possibly even fully automatic). Requesting/suggesting such changes in an update PR just causes extra, unnecessary work, that slows down the processing of PRs.
