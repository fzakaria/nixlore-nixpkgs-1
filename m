From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate lib.derivations to doc-comment format
Date: Tue, 21 May 2024 06:26:38 +0000
Message-ID: <312217.rc1607711319@nixpkgs.nixlore.dev>
In-Reply-To: <312217.patch.7f38a9ce115a@nixpkgs.nixlore.dev>
References: <312217@nixpkgs.nixlore.dev> <312217.patch.7f38a9ce115a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312217#discussion_r1607711319
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -61,26 +61,37 @@ in
> [...]
> +        the `meta` package attribute, which is usually specified through
> +        `mkDerivation`.
> +
> +    : passthru
> +      : Optional list of assumed outputs. Default: ["out"]
> +
> +        This must match the set of outputs that the returned derivation has.
> +        You must use this when the derivation has multiple outputs.

```suggestion
      : Optional extra values to add to the returned attrset.

        This can be used for adding package attributes, such as `tests`.
```
