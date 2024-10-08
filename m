From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tabby: 0.11.0 -> 0.14.0
Date: Tue, 08 Oct 2024 18:39:31 +0000
Message-ID: <334179.rc1792345033@nixpkgs.nixlore.dev>
In-Reply-To: <334179.patch.c6fda478ae7b@nixpkgs.nixlore.dev>
References: <334179@nixpkgs.nixlore.dev> <334179.patch.c6fda478ae7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334179#discussion_r1792345033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -138,32 +144,33 @@ rustPlatform.buildRustPackage {
> [...]
>    # Fails with:
>    # file cannot create directory: /var/empty/local/lib64/cmake/Llama
>    doCheck = false;
>  
>    passthru.updateScript = nix-update-script { };
>  
> +  patches = [ ];
> +

```suggestion
```
