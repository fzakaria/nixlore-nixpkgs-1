From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-curl: init at 0.9
Date: Wed, 12 Mar 2025 19:58:26 +0000
Message-ID: <388325.rc1992206602@nixpkgs.nixlore.dev>
In-Reply-To: <388325.patch.b201ed196cd7@nixpkgs.nixlore.dev>
References: <388325@nixpkgs.nixlore.dev> <388325.patch.b201ed196cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388325#discussion_r1992206602
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-curl/package.nix b/pkgs/by-name/gu/guile-curl/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    description = "Bindings to cURL for GNU Guile";
> +    homepage = "https://github.com/spk121/guile-curl";
> +    changelog = "https://github.com/spk121/guile-curl/releases/tag/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ ethancedwards8 ];
> +    platforms = guile.meta.platforms;
> +  };
> +

(nit)
```suggestion
```
