From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Fri, 29 Aug 2025 15:07:46 +0000
Message-ID: <422562.rc2310427084@nixpkgs.nixlore.dev>
In-Reply-To: <422562.patch.261fc46846ec@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.patch.261fc46846ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2310427084
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    longDescription = "This is a fork of [rdiankov/collada-dom](https://github.com/rdiankov/collada-dom) which has been unmaintained for six years.";
> +    homepage = "https://github.com/Gepetto/collada-dom";
> +    changelog = "https://github.com/Gepetto/collada-dom/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      sigmasquadron
> +      marius851000
> +    ];

```suggestion
      nim65s
    ];
```

Since I maintain that fork, it would be better for me to get the right notifications about issues :)
