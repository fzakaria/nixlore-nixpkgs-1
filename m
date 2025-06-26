From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svd2rust-form: init at 0.13.0
Date: Thu, 26 Jun 2025 10:37:43 +0000
Message-ID: <420171.rc2168757360@nixpkgs.nixlore.dev>
In-Reply-To: <420171.patch.8ace7bce144c@nixpkgs.nixlore.dev>
References: <420171@nixpkgs.nixlore.dev> <420171.patch.8ace7bce144c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420171#discussion_r2168757360
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svd2rust-form/package.nix b/pkgs/by-name/sv/svd2rust-form/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    homepage = "https://github.com/djmcgill/form";
> +    changelog = "https://github.com/djmcgill/form/blob/main/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ fidgetingbits ];
> +  };
> +}

```suggestion
})
```
