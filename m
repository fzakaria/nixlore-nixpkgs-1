From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Thu, 11 Sep 2025 03:49:50 +0000
Message-ID: <377405.rc2338443549@nixpkgs.nixlore.dev>
In-Reply-To: <377405.rc1990233356@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.rc1990233356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r2338443549
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PrestonHager";
> +    repo = "lintrunner";
> +    tag = "v${version}";
> +    hash = "sha256-CYSNEDT9RO7bnVW8zcDDJOva4GOKGMNs1CcU//IbBrc=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {

Switched to newer `fetchCargoVendor` in https://github.com/NixOS/nixpkgs/pull/377405/commits/c319c93dbd91a13cca17ecd44c31e70523880431
