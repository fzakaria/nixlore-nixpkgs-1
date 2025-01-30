From: "anstylian" <anstylian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Thu, 30 Jan 2025 23:34:21 +0000
Message-ID: <378105.rc1936449283@nixpkgs.nixlore.dev>
In-Reply-To: <378105.rc1936293508@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev> <378105.rc1936293508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#discussion_r1936449283
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/snarkvm/default.nix b/pkgs/applications/blockchains/snarkvm/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  cargoHash = "";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +

When should this be used?
```
  passthru.updateScript = nix-update-script { };  
```
