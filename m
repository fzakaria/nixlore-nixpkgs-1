From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] space2meta: init at 0.2.0
Date: Wed, 07 May 2025 00:16:47 +0000
Message-ID: <404752.rc2076570700@nixpkgs.nixlore.dev>
In-Reply-To: <404752.patch.684380187e30@nixpkgs.nixlore.dev>
References: <404752@nixpkgs.nixlore.dev> <404752.patch.684380187e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404752#discussion_r2076570700
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/space2meta.nix b/pkgs/tools/inputmethods/interception-tools/space2meta.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitLab,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation rec {

Lets use `finalAttrs` pattern for better overide flexibility, see:
- #315337
