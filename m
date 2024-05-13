From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svelte-language-server: Use buildNpmPackage
Date: Mon, 13 May 2024 13:21:50 +0000
Message-ID: <311260.rc1598469272@nixpkgs.nixlore.dev>
In-Reply-To: <311260.patch.a46ce7c77d9d@nixpkgs.nixlore.dev>
References: <311260@nixpkgs.nixlore.dev> <311260.patch.a46ce7c77d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311260#discussion_r1598469272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svelte-language-server/package.nix b/pkgs/by-name/sv/svelte-language-server/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  dontNpmBuild = true;
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "A language server (implementing the language server protocol) for Svelte.";

```suggestion
    description = "Language server (implementing the language server protocol) for Svelte";
```
