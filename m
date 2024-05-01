From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghciwatch: init at 0.5.10
Date: Wed, 01 May 2024 17:13:47 +0000
Message-ID: <308276.rc1586525729@nixpkgs.nixlore.dev>
In-Reply-To: <308276.patch.146620937748@nixpkgs.nixlore.dev>
References: <308276@nixpkgs.nixlore.dev> <308276.patch.146620937748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308276#discussion_r1586525729
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghciwatch/package.nix b/pkgs/by-name/gh/ghciwatch/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Ghci-based file watching recompiler for Haskell development";
> +    homepage = "https://github.com/MercuryTechnologies/ghciwatch";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mangoiv _9999years ];
> +    mainProgram = "ghciwatch";
> +  };

```suggestion
  };
  
  passthru.updateScript = nix-update-script {};
```
