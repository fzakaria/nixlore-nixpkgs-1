From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copygen: init at 0.4.1
Date: Tue, 01 Jul 2025 02:08:57 +0000
Message-ID: <421359.rc2176261546@nixpkgs.nixlore.dev>
In-Reply-To: <421359.patch.69cead47f9cd@nixpkgs.nixlore.dev>
References: <421359@nixpkgs.nixlore.dev> <421359.patch.69cead47f9cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421359#discussion_r2176261546
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copygen/package.nix b/pkgs/by-name/co/copygen/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-dOIGGZWtr8F82YJRXibdw3MvohLFBQxD+Y4OkZIJc2s=";
> +  subPackages = [ "." ];
> +  proxyVendor = true;
> +
> +  meta = {
> +    description = "Copygen";

```suggestion
    description = "Command-line and programmatic Go code generator that generates custom type-based code";
```
