From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stow: support cross compilation
Date: Thu, 27 Jun 2024 17:55:28 +0000
Message-ID: <322091.rc1657564413@nixpkgs.nixlore.dev>
In-Reply-To: <322091.rc1657485418@nixpkgs.nixlore.dev>
References: <322091@nixpkgs.nixlore.dev> <322091.rc1657485418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322091#discussion_r1657564413
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/stow/default.nix b/pkgs/tools/misc/stow/default.nix
> @@ -14,6 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-p7rGc9qiRs9U/7SKET6t0gSmFWMOdrU7X2TYGidbd7M=";
>    };
>  
> +  nativeBuildInputs = [ perlPackages.perl ];

good catch! That's now removed.
