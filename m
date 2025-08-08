From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] embedded-mono-img: init at 0.1.0
Date: Fri, 08 Aug 2025 06:53:22 +0000
Message-ID: <391420.rc2262094251@nixpkgs.nixlore.dev>
In-Reply-To: <391420.patch.fa7ec426b317@nixpkgs.nixlore.dev>
References: <391420@nixpkgs.nixlore.dev> <391420.patch.fa7ec426b317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391420#discussion_r2262094251
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/embedded-mono-img/package.nix b/pkgs/by-name/em/embedded-mono-img/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    license = with lib.licenses; [
> +      mit # or
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [ kpcyrd ];
> +    platforms = lib.platforms.all;
> +  };
> +}

```suggestion
})
```
