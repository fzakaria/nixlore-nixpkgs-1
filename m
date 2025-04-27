From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smctemp: init at 0.6.0
Date: Sun, 27 Apr 2025 09:48:35 +0000
Message-ID: <394206.rc2062579307@nixpkgs.nixlore.dev>
In-Reply-To: <394206.patch.6754257b0a35@nixpkgs.nixlore.dev>
References: <394206@nixpkgs.nixlore.dev> <394206.patch.6754257b0a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394206#discussion_r2062579307
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smctemp/package.nix b/pkgs/by-name/sm/smctemp/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  darwin,
> +}:
> +
> +stdenv.mkDerivation rec {

Lets use `finalAttrs` for override flexibility
