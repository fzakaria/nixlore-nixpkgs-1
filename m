From: "albertilagan" <albertilagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdall-proxy: init at 0.15.5
Date: Sat, 01 Mar 2025 06:05:28 +0000
Message-ID: <385501.rc1976319345@nixpkgs.nixlore.dev>
In-Reply-To: <385501.rc1976315944@nixpkgs.nixlore.dev>
References: <385501@nixpkgs.nixlore.dev> <385501.rc1976315944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385501#discussion_r1976319345
X-GitHub-Login: albertilagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  fetchFromGitHub,
> +  buildGoModule,
> +  lib,
> +}:
> +let
> +  version = "0.15.5";

it's because latest depends on `go 1.24` and is giving an error regarding the version of `go` when I run `nix-build -A heimdall-proxy`

let me try again.
