From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 01:00:52 +0000
Message-ID: <355785.rc1843062218@nixpkgs.nixlore.dev>
In-Reply-To: <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1843062218
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +      description = "Rust In-Memory K-V Store with Redis-Style File Persistence and Secondary Indices";
> +      homepage = "https://gitlab.com/porn-vault/izzy";
> +      license = lib.licenses.gpl3;
> +      maintainers = with maintainers; [ luNeder ];
> +      platforms = lib.platforms.all;
> +      mainProgram = "izzy";
> +    };
> +  };

```suggestion
  };
  
  pnpm = pnpm_9;
```

I would also recommend "pinning" the pnpm version here. This helps yourself and others avoid needing to do this later if `pnpm` updates to a version that this package no longer uses (like the eventual v10)
