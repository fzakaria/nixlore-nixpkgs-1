From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cuelang: refactor
Date: Thu, 28 Mar 2024 15:43:37 +0000
Message-ID: <299764.rc1543196028@nixpkgs.nixlore.dev>
In-Reply-To: <299764@nixpkgs.nixlore.dev>
References: <299764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299764#discussion_r1543196028
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cuelang/tests/001-all-good.nix b/pkgs/by-name/cu/cuelang/tests/001-all-good.nix
> @@ -0,0 +1,17 @@
> +{ lib
> +, stdenvNoCC
> +, cue
> +}:
> +
> +stdenvNoCC.mkDerivation {

I think `runCommand` would be preferable to `stdenvNoCC` with `buildCommand`?
