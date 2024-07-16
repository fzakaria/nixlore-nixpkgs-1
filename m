From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtract: init at 0.3.0
Date: Tue, 16 Jul 2024 18:51:20 +0000
Message-ID: <327689.rc1679918119@nixpkgs.nixlore.dev>
In-Reply-To: <327689.patch.4d36c7a6c7fa@nixpkgs.nixlore.dev>
References: <327689@nixpkgs.nixlore.dev> <327689.patch.4d36c7a6c7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327689#discussion_r1679918119
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtract/package.nix b/pkgs/by-name/ni/nixtract/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  cargoHash = "sha256-fawBRIVcOhtDxxRYCf+HWYadoSB/ENKguTbS0M4odVU=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs =
> +    [ openssl ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.libiconv

```suggestion
      libiconv
```
