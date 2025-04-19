From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just-lsp: init at 0.2.0
Date: Sat, 19 Apr 2025 12:18:07 +0000
Message-ID: <400009.rc2051464865@nixpkgs.nixlore.dev>
In-Reply-To: <400009.patch.6bb2e73ec98f@nixpkgs.nixlore.dev>
References: <400009@nixpkgs.nixlore.dev> <400009.patch.6bb2e73ec98f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400009#discussion_r2051464865
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/just-lsp/package.nix b/pkgs/by-name/ju/just-lsp/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-qPMtYaCvSAnLXrLX20QKbgXo9L1HYxJW4uZIzXhpD/A=";
> +
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://github.com/terror/just-lsp";
> +    description = "A language server for just";

```suggestion
    description = "Language server for just";
```
