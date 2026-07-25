From: "mcmah309" <mcmah309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containeryard: init at 0.3.12
Date: Sat, 25 Jul 2026 13:51:09 +0000
Message-ID: <371544.rc3650271354@nixpkgs.nixlore.dev>
In-Reply-To: <371544.rc1956825299@nixpkgs.nixlore.dev>
References: <371544@nixpkgs.nixlore.dev> <371544.rc1956825299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371544#discussion_r3650271354
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/containeryard/package.nix b/pkgs/by-name/co/containeryard/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mcmah309";
> +    repo = "containeryard";
> +    tag = "v${version}";
> +    hash = "sha256-L73HTmfdcGKD+TKRt34Ai8SUwCEuuMEo4k0lC9g7K+U=";
> +    fetchSubmodules = true;

Removed the fetch as it is not needed
