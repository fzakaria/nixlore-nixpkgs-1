From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/simplesamlphp: init
Date: Thu, 16 May 2024 16:46:00 +0000
Message-ID: <312251.rc1603718018@nixpkgs.nixlore.dev>
In-Reply-To: <312251.rc1603712783@nixpkgs.nixlore.dev>
References: <312251@nixpkgs.nixlore.dev> <312251.rc1603712783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312251#discussion_r1603718018
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplesamlphp/package.nix b/pkgs/by-name/si/simplesamlphp/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "simplesamlphp";
> +    repo = "simplesamlphp";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-Qmy9fuZq8MBqvYV6/u3Dg92pHHicuUhdNeB22u4hwwA=";
> +  };
> +
> +  php = php.buildEnv {

The default PHP version already includes a comprehensive set of extensions, see: https://github.com/NixOS/nixpkgs/blob/d5f39744c87dbbfe55a1d8ae2da409293b2d2760/pkgs/development/interpreters/php/8.1.nix#L17

Isn't this enough?
