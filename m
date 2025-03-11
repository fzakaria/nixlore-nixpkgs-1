From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Tue, 11 Mar 2025 22:53:24 +0000
Message-ID: <377405.rc1990233356@nixpkgs.nixlore.dev>
In-Reply-To: <377405.patch.129c4bfbbc5e@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.patch.129c4bfbbc5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r1990233356
X-GitHub-Login: FliegendeWurst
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

Please switch to the newer fetchCargoVendor #378288
