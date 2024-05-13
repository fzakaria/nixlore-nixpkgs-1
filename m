From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svelte-language-server: Use buildNpmPackage
Date: Mon, 13 May 2024 13:21:42 +0000
Message-ID: <311260.rc1598469092@nixpkgs.nixlore.dev>
In-Reply-To: <311260.patch.a46ce7c77d9d@nixpkgs.nixlore.dev>
References: <311260@nixpkgs.nixlore.dev> <311260.patch.a46ce7c77d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311260#discussion_r1598469092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svelte-language-server/package.nix b/pkgs/by-name/sv/svelte-language-server/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "A language server (implementing the language server protocol) for Svelte.";
> +    downloadPage = "https://www.npmjs.com/package/svelte-language-server";
> +    homepage = "https://github.com/sveltejs/language-tools";
> +    license = lib.licenses.mit; # no license specified

```suggestion
    license = lib.licenses.mit;
```
there is a license https://github.com/sveltejs/language-tools/blob/master/package.json#L5
