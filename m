From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pydub: fix build
Date: Tue, 04 Feb 2025 19:45:09 +0000
Message-ID: <375715.rc1941795714@nixpkgs.nixlore.dev>
In-Reply-To: <375715.patch.9bd11382cefc@nixpkgs.nixlore.dev>
References: <375715@nixpkgs.nixlore.dev> <375715.patch.9bd11382cefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375715#discussion_r1941795714
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydub/default.nix b/pkgs/development/python-modules/pydub/default.nix
> @@ -40,7 +38,18 @@ buildPythonPackage rec {
>      })
>    ];
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [
> +    setuptools-scm

I don't see any mention of setuptools-scm upstream.
