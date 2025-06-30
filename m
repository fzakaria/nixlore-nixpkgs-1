From: "alejandro-angulo" <alejandro-angulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Mon, 30 Jun 2025 23:21:54 +0000
Message-ID: <419604.rc2176133676@nixpkgs.nixlore.dev>
In-Reply-To: <419604.patch.4acc22caf616@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev> <419604.patch.4acc22caf616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#discussion_r2176133676
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,60 +1,109 @@
> [...]
> +        lib.makeBinPath [
> +          bun
> +          go
> +        ]
> +      } \
> +      --add-flags "run --prefer-offline --no-install --cwd $out ./packages/opencode/src/index.ts"
> +
> +    runHook preInstall

```suggestion
    runHook postInstall
```
