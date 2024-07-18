From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.node2nix: use top-level cctools in generated files
Date: Thu, 18 Jul 2024 13:03:09 +0000
Message-ID: <328167.rc1682800051@nixpkgs.nixlore.dev>
In-Reply-To: <328167.patch.97930732dfc8@nixpkgs.nixlore.dev>
References: <328167@nixpkgs.nixlore.dev> <328167.patch.97930732dfc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328167#discussion_r1682800051
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -196,6 +196,11 @@ final: prev: {
>            url = "https://github.com/svanderburg/node2nix/commit/3b63e735458947ef39aca247923f8775633363e5.patch";
>            hash = "sha256-pe8Xm4mjPh9oKXugoMY6pRl8YYgtdw0sRXN+TienalU=";
>          })
> +        # Use top-level cctools in generated files - PR svanderburg/node2nix#334
> +        (fetchpatch {
> +          url = "https://github.com/svanderburg/node2nix/pull/334/commits/31c308bba5f39ea0105f66b9f40dbe57fed7a292.patch";

```suggestion
          url = "https://github.com/svanderburg/node2nix/commit/31c308bba5f39ea0105f66b9f40dbe57fed7a292.patch";
```
