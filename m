From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghciwatch: init at 0.5.10
Date: Thu, 02 May 2024 00:42:37 +0000
Message-ID: <308276.rc1586951621@nixpkgs.nixlore.dev>
In-Reply-To: <308276.rc1586926093@nixpkgs.nixlore.dev>
References: <308276@nixpkgs.nixlore.dev> <308276.rc1586926093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308276#discussion_r1586951621
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghciwatch/package.nix b/pkgs/by-name/gh/ghciwatch/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "Ghci-based file watching recompiler for Haskell development";
> +    homepage = "https://github.com/MercuryTechnologies/ghciwatch";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mangoiv _9999years ];
> +    mainProgram = "ghciwatch";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

I think i misread on account of reviewing on phone. it was below meta (unusual) and so i thought it was in meta.passthru.updateScript. can re-check when i get home
