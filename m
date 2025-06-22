From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-ultitile: init at 1.3.0
Date: Sun, 22 Jun 2025 20:26:23 +0000
Message-ID: <419073.rc2160478850@nixpkgs.nixlore.dev>
In-Reply-To: <419073.patch.173c62d2ca5b@nixpkgs.nixlore.dev>
References: <419073@nixpkgs.nixlore.dev> <419073.patch.173c62d2ca5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419073#discussion_r2160478850
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river-ultitile/package.nix b/pkgs/by-name/ri/river-ultitile/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +          - a vertical stack,
> +          - a horizontal stack, and
> +          - a monocle layout,
> +      - optional per-tag-per-output state.
> +    '';
> +    changelog = "https://git.sr.ht/~midgard/river-ultitile/tree/v${finalAttrs.version}/item/CHANGELOG.md";
> +    homepage = "https://git.sr.ht/~midgard/river-ultitile";
> +    license = lib.licenses.gpl3;

This is actually "or later".

```suggestion
    license = lib.licenses.gpl3Plus;
```
