From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpcwebproxy: init at 0.15.0
Date: Sat, 04 Jan 2025 16:49:18 +0000
Message-ID: <289071.rc1903124822@nixpkgs.nixlore.dev>
In-Reply-To: <289071.patch.5fed8dc1e8a4@nixpkgs.nixlore.dev>
References: <289071@nixpkgs.nixlore.dev> <289071.patch.5fed8dc1e8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289071#discussion_r1903124822
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grpcwebproxy/package.nix b/pkgs/by-name/gr/grpcwebproxy/package.nix
> @@ -0,0 +1,24 @@
> +{ buildGoModule, fetchFromGitHub, lib }:

This needs a nixfmt run.
