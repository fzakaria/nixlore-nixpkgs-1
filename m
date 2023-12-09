From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] when: init at 1.1.45
Date: Sat, 09 Dec 2023 11:55:41 +0000
Message-ID: <268055.rc1421408606@nixpkgs.nixlore.dev>
In-Reply-To: <268055.patch.38fe5aa51199@nixpkgs.nixlore.dev>
References: <268055@nixpkgs.nixlore.dev> <268055.patch.38fe5aa51199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268055#discussion_r1421408606
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/when/package.nix b/pkgs/by-name/wh/when/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +, stdenvNoCC
> +, perl
> +, installShellFiles
> +, fetchFromBitbucket
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname   = "when";

The let clause is not needed when using the finalAttrs pattern.
