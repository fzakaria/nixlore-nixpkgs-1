From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-ai: init at v0.0.9
Date: Wed, 21 May 2025 12:44:22 +0000
Message-ID: <408030.rc2100198510@nixpkgs.nixlore.dev>
In-Reply-To: <408030.rc2100197248@nixpkgs.nixlore.dev>
References: <408030@nixpkgs.nixlore.dev> <408030.rc2100197248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408030#discussion_r2100198510
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-ai/package.nix b/pkgs/by-name/ku/kubectl-ai/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {

`rec` to point to versions is deprecated, you shouldn't use it here.
