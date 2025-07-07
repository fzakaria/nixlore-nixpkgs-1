From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crates-lsp: init at version 0.4.3
Date: Mon, 07 Jul 2025 15:01:30 +0000
Message-ID: <380675.rc2190348856@nixpkgs.nixlore.dev>
In-Reply-To: <380675.patch.f2dc774b222b@nixpkgs.nixlore.dev>
References: <380675@nixpkgs.nixlore.dev> <380675.patch.f2dc774b222b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380675#discussion_r2190348856
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crates-lsp/package.nix b/pkgs/by-name/cr/crates-lsp/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    homepage = "https://github.com/MathiasPius/crates-lsp";
> +    changelog = "https://github.com/MathiasPius/crates-lsp/blob/v${version}/CHANGELOG.md";
> +    mainProgram = "crates-lsp";
> +    license = [ lib.licenses.mit ];
> +    maintainers = [ lib.maintainers.kpbaks ];
> +    platforms = lib.platforms.all;
> +  };
> +}

```suggestion
})
```
