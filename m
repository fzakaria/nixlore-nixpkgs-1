From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fm-go: init at 0.16.0
Date: Thu, 29 Feb 2024 16:04:16 +0000
Message-ID: <291216.rc1507826319@nixpkgs.nixlore.dev>
In-Reply-To: <291216.patch.3b0e6fce08a4@nixpkgs.nixlore.dev>
References: <291216@nixpkgs.nixlore.dev> <291216.patch.3b0e6fce08a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291216#discussion_r1507826319
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fm-go/package.nix b/pkgs/by-name/fm/fm-go/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +      changelog = "https://github.com/mistakenelf/fm/releases/tag/${finalAttrs.src.rev}";
> +      license = with lib.licenses; [ mit ];
> +      mainProgram = "fm";
> +      maintainers = with lib.maintainers; [ AndersonTorres ];
> +    };
> +  };
> +in
> +buildGoModule finalAttrs

I am not really a fan of this approach, but I think this depends on the individual instead of being something that we should enforce as a style guideline.
