From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfcgal: init at 1.5.2
Date: Wed, 04 Sep 2024 14:23:16 +0000
Message-ID: <338058.rc1743903372@nixpkgs.nixlore.dev>
In-Reply-To: <338058.patch.4cc4221e41b8@nixpkgs.nixlore.dev>
References: <338058@nixpkgs.nixlore.dev> <338058.patch.4cc4221e41b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338058#discussion_r1743903372
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfcgal/package.nix b/pkgs/by-name/sf/sfcgal/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    description = "C++ wrapper library around CGAL with the aim of supporting ISO 191007:2013 and OGC Simple Features for 3D operations";
> +    homepage = "https://sfcgal.gitlab.io/SFCGAL/";
> +    changelog = "https://gitlab.com/sfcgal/SFCGAL/-/releases/v${version}";
> +    license = licenses.lgpl2;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.fqidz ];
> +  };
> +}

```suggestion
})
```
