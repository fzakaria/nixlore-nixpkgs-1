From: "Eggflaw" <Eggflaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luau-lsp: init at 1.28.1
Date: Sun, 31 Mar 2024 08:03:22 +0000
Message-ID: <297426.rc1545574760@nixpkgs.nixlore.dev>
In-Reply-To: <297426.rc1545353799@nixpkgs.nixlore.dev>
References: <297426@nixpkgs.nixlore.dev> <297426.rc1545353799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297426#discussion_r1545574760
X-GitHub-Login: Eggflaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "JohnnyMorganz";
> +    repo = "luau-lsp";
> +    rev = finalAttrs.version;
> +    hash = "sha256-5+m5tLX0DRHrV6yI/SXc39orpAu1DlBmpNQ/rt7LUjQ=";
> +    fetchSubmodules = true;
> +  };
> +
> +  # Build fails if this is false

> do you know why ? seems like it could break several builds ?

If I set it to false the build fails with the error "Error: could not load cache"
log: https://gist.github.com/Eggflaw/795b8b25992eb976acf2de62ca4be702
I don't know why this happens but setting it true fixes the issue

> Have you tried settings cmakeFlagsArray accordingly ?

sorry but I am new to this. I don't know how to incoporate it
