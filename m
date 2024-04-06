From: "Eggflaw" <Eggflaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luau-lsp: init at 1.28.1
Date: Sat, 06 Apr 2024 09:16:27 +0000
Message-ID: <297426.rc1554554334@nixpkgs.nixlore.dev>
In-Reply-To: <297426.rc1545353799@nixpkgs.nixlore.dev>
References: <297426@nixpkgs.nixlore.dev> <297426.rc1545353799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297426#discussion_r1554554334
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

should `dontUseCmakeConfigure` be false as much as possible? if I made it true, would there be any consequences from it?
