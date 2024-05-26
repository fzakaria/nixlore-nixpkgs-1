From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libitl: init at 0.1.8
Date: Sun, 26 May 2024 10:00:50 +0000
Message-ID: <314794.rc1615147444@nixpkgs.nixlore.dev>
In-Reply-To: <314794.patch.ce3258ddf557@nixpkgs.nixlore.dev>
References: <314794@nixpkgs.nixlore.dev> <314794.patch.ce3258ddf557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314794#discussion_r1615147444
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libitl/package.nix b/pkgs/by-name/li/libitl/package.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libitl";
> +  version = "0.1.8";

Can you clarify how this version number was selected? It doesn't seem to match any upstream tags or information.

If upstream does not have a reliable, maintained versioning scheme, and you are simply following the master branch (Which appears to be the case), then you should consider using the `unstable-<date>` format instead.
