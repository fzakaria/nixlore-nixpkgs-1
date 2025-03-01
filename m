From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdall-proxy: init at 0.15.5
Date: Sat, 01 Mar 2025 05:21:26 +0000
Message-ID: <385501.rc1976307288@nixpkgs.nixlore.dev>
In-Reply-To: <385501.rc1974997040@nixpkgs.nixlore.dev>
References: <385501@nixpkgs.nixlore.dev> <385501.rc1974997040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385501#discussion_r1976307288
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  fetchFromGitHub,
> +  buildGoModule,
> +  lib,
> +}:
> +let
> +  pname = "heimdall-proxy";

What I mean is that there's no need to put it there, it must be inside the derivation itself, no let/in clause needed.
