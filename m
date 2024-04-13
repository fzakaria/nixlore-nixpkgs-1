From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiasl: init at 1.1.67
Date: Sat, 13 Apr 2024 11:01:11 +0000
Message-ID: <302104.rc1563954667@nixpkgs.nixlore.dev>
In-Reply-To: <302104.patch.5e0952e26454@nixpkgs.nixlore.dev>
References: <302104@nixpkgs.nixlore.dev> <302104.patch.5e0952e26454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302104#discussion_r1563954667
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xiasl/package.nix b/pkgs/by-name/xi/xiasl/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    })
> +  ];
> +
> +  meta = {
> +    description = "A cross-platform DSDT & SSDT IDE";
> +    homepage = "https://github.com/ic005k/Xiasl";
> +    downloadPage = "${finalAttrs.meta.homepage}/releases";
> +    changelog = "${finalAttrs.meta.downloadPage}/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/ic005k/Xiasl/tag/${finalAttrs.version}";
```
