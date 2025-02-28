From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airtame: init at 4.12.0
Date: Fri, 28 Feb 2025 07:47:45 +0000
Message-ID: <385723.rc1974955146@nixpkgs.nixlore.dev>
In-Reply-To: <385723.rc1974916879@nixpkgs.nixlore.dev>
References: <385723@nixpkgs.nixlore.dev> <385723.rc1974916879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385723#discussion_r1974955146
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airtame/package.nix b/pkgs/by-name/ai/airtame/package.nix
> @@ -0,0 +1,134 @@
> +{
> +  stdenv,
> +  fetchurl,
> +  autoPatchelfHook,
> +  dpkg,
> +  makeWrapper,

See: https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper

> Using the makeBinaryWrapper implementation is usually preferred, as it creates a tiny compiled wrapper executable, that can be used as a shebang interpreter.
