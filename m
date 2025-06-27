From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: init at 0.10.10
Date: Fri, 27 Jun 2025 07:32:34 +0000
Message-ID: <419845.rc2171028710@nixpkgs.nixlore.dev>
In-Reply-To: <419845.patch.89e05d6c71d0@nixpkgs.nixlore.dev>
References: <419845@nixpkgs.nixlore.dev> <419845.patch.89e05d6c71d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419845#discussion_r2171028710
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iw/iw4x-launcher/package.nix b/pkgs/by-name/iw/iw4x-launcher/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-VJxOkgk96DnmnlBh5jDFjKVDv7eMtx8RHg7qn0gQpaU=";
> +  };
> +
> +  cargoHash = "sha256-nAqT4lkn9H9Yh87Ud+GtRAwgoFbAZNhJtWq2GgrcFbk=";
> +
> +  nativeBuildInputs = [ perl ];
> +

```suggestion
  buildInputs = [ openssl ];

  env.OPENSSL_NO_VENDOR = true;
```
