From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Mon, 15 Jan 2024 21:56:31 +0000
Message-ID: <266467.rc1452765065@nixpkgs.nixlore.dev>
In-Reply-To: <266467.patch.ca76d94d6b46@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.patch.ca76d94d6b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1452765065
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

why is this necessary?
