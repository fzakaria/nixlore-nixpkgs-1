From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ks: init at 0.0.4
Date: Fri, 17 May 2024 10:02:08 +0000
Message-ID: <312401.rc1604684307@nixpkgs.nixlore.dev>
In-Reply-To: <312401@nixpkgs.nixlore.dev>
References: <312401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312401#discussion_r1604684307
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/ks/default.nix b/pkgs/os-specific/darwin/ks/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {

For a `mkDerivation`, it's preferable to use `finalAttrs` instead of `rec`
