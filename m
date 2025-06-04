From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rp2040js: init at 1.1.1
Date: Wed, 04 Jun 2025 07:39:19 +0000
Message-ID: <413734.rc2125903278@nixpkgs.nixlore.dev>
In-Reply-To: <413734.patch.c6601b36d38f@nixpkgs.nixlore.dev>
References: <413734@nixpkgs.nixlore.dev> <413734.patch.c6601b36d38f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413734#discussion_r2125903278
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rp2040js/package.nix b/pkgs/by-name/rp/rp2040js/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "rp2040js";
> +      inherit version;
> +    };
> +  };
> +})

Minor nit: passthru normally is sorted above meta
