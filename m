From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-server-runner: init at 1.0.0
Date: Fri, 25 Apr 2025 18:26:39 +0000
Message-ID: <400146.rc2060703758@nixpkgs.nixlore.dev>
In-Reply-To: <400146.patch.0e1111974587@nixpkgs.nixlore.dev>
References: <400146@nixpkgs.nixlore.dev> <400146.patch.0e1111974587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400146#discussion_r2060703758
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasm-server-runner/package.nix b/pkgs/by-name/wa/wasm-server-runner/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "wasm-server-runner";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-3ARVVA+W9IS+kpV8j5lL/z6/ZImDaA+m0iEEQ2mSiTw=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-FrnCmfSRAePZuWLC1/iRJ87CwLtgWRpbk6nJLyQQIT8=";
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
