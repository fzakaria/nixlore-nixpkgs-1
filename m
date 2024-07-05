From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: init at 0.4.0
Date: Fri, 05 Jul 2024 07:38:53 +0000
Message-ID: <324393.rc1666448257@nixpkgs.nixlore.dev>
In-Reply-To: <324393.patch.56cfe4c4a498@nixpkgs.nixlore.dev>
References: <324393@nixpkgs.nixlore.dev> <324393.patch.56cfe4c4a498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324393#discussion_r1666448257
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-i4PM82vGb9Z2pwW006114/h9crokVLUpLxNjr7tgAU8=";
> +  };
> +
> +  cargoHash = "sha256-DS56H2XjEgdXC9TKLjwyfLpFHB9dUThhr8pNFEJuAZE=";
> +
> +  meta = {
> +    description = "fuzzel launcher based on yaml configuration";

```suggestion
    description = "Fuzzel launcher based on yaml configuration";
```
