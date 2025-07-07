From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] malloc improvements
Date: Mon, 07 Jul 2025 05:51:21 +0000
Message-ID: <423081.rc2189033580@nixpkgs.nixlore.dev>
In-Reply-To: <423081.patch.276a67c5de31@nixpkgs.nixlore.dev>
References: <423081@nixpkgs.nixlore.dev> <423081.patch.276a67c5de31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423081#discussion_r2189033580
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpmalloc/package.nix b/pkgs/by-name/rp/rpmalloc/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    homepage = " https://github.com/mjansson/rpmalloc";
> +    changelog = "https://github.com/mjansson/rpmalloc/blob/${src.rev}/CHANGELOG";
> +    license = lib.licenses.bsd0;
> +    maintainers = with lib.maintainers; [ sielicki ];
> +    mainProgram = "rpmalloc";
> +    platforms = lib.platforms.all;
> +  };
> +}

```suggestion
})
```
