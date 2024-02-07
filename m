From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Wed, 07 Feb 2024 15:58:52 +0000
Message-ID: <266467.rc1481710945@nixpkgs.nixlore.dev>
In-Reply-To: <266467.rc1452765065@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.rc1452765065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1481710945
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
> @@ -43,6 +44,7 @@ buildPythonPackage rec {
>      jax
>      msgpack
>      numpy
> +    orbax-checkpoint

I guess more precisely my question is: why is this necessary now? We're not changing the version or `src` of flax in any way in this PR. Was it the case that flax was not building successfully prior to this PR?
