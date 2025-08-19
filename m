From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peacock: init at 8.3.0
Date: Tue, 19 Aug 2025 07:33:09 +0000
Message-ID: <415306.rc2284387414@nixpkgs.nixlore.dev>
In-Reply-To: <415306.patch.f6f16b8b98aa@nixpkgs.nixlore.dev>
References: <415306@nixpkgs.nixlore.dev> <415306.patch.f6f16b8b98aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415306#discussion_r2284387414
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peacock/package.nix b/pkgs/by-name/pe/peacock/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +      url = "https://github.com/thepeacockproject/Peacock/commit/9ce9c82a74429a7811c538c232b3171d5368db24.patch";
> +      hash = "sha256-O8uL5ZQSNeTZmtmKyKJ50TO4BrBUcblz2SKUO1YGmHc=";
> +    })
> +    # fix: serve webui relative to the current module
> +    (fetchpatch2 {
> +      url = "https://github.com/thepeacockproject/Peacock/commit/95e3de4554206197621315d00e863c00bf079ed7.patch";
> +      hash = "sha256-cwaspB1yJp7d9Wa8b/wQTpQ0EJhFbpRV2dxS69jFEOo=";
> +    })

These have been added to 8.20.
