From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: 0.8.5 -> 0.10.0
Date: Sun, 17 Dec 2023 08:00:07 +0000
Message-ID: <274806.rc1429054190@nixpkgs.nixlore.dev>
In-Reply-To: <274806.patch.b94c806d9380@nixpkgs.nixlore.dev>
References: <274806@nixpkgs.nixlore.dev> <274806.patch.b94c806d9380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274806#discussion_r1429054190
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
> @@ -6,18 +6,18 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-jrvNZGO1VIDo6Mz3NKda1C7qZUtF9T00CAFK8yoGWjc=";
> +    rev = "v0.9.0";
> +    hash = "sha256-LDVYSVI7hYR9eVpq5xb1rUnT9DG4b97qHl3oy+hZu3Q=";
>    };
>  
> -  cargoSha256 = "sha256-JOnvlabCr3fZsIIRc2qTjf50Ga83zL8Aoo2sqzMBs7g=";
> +  cargoSha256 = "sha256-bB07rZ4QZ8ALIQudbJAqudxUFe68LSX6AKxNFy5xg+8=";

```suggestion
  cargoHash = "sha256-bB07rZ4QZ8ALIQudbJAqudxUFe68LSX6AKxNFy5xg+8=";
```
