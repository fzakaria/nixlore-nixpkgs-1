From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Thu, 09 Jul 2026 16:19:40 +0000
Message-ID: <521762.rc3553165213@nixpkgs.nixlore.dev>
In-Reply-To: <521762.rc3397732459@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.rc3397732459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3553165213
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260709161940.8P6oR_txCPX9F2X97cB5gLxV-ous-5zq_Bp5hBoM3d0@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,285 @@
> [...]
> +        writableTmpDirAsHomeHook
> +      ]
> +      ++ lib.optionals stdenv.hostPlatform.isLinux [
> +        autoPatchelfHook
> +      ];
> +
> +      buildInputs = lib.optionals stdenv.hostPlatform.isLinux (
> +        map lib.getLib [

Any luck, @marcin-serwin ?
