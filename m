From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] git: 2.44.1 -> 2.45.1
Date: Wed, 22 May 2024 13:08:30 +0000
Message-ID: <312211.rc1609922471@nixpkgs.nixlore.dev>
In-Reply-To: <312211.patch.f3692ef62788@nixpkgs.nixlore.dev>
References: <312211@nixpkgs.nixlore.dev> <312211.patch.f3692ef62788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312211#discussion_r1609922471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -233,51 +317,68 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +                       }" \
> +                       --prefix PATH : "${svn.out}/bin" ''
> +      else
> +        ''
> +          # replace git-svn by notification script
> +                 notSupported $out/libexec/git-core/git-svn
> +        ''
> +    )

bruh, the formatter is just uglyfing the code
