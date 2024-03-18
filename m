From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immersed-vr: add support for darwin
Date: Mon, 18 Mar 2024 15:07:48 +0000
Message-ID: <290893.rc1528745903@nixpkgs.nixlore.dev>
In-Reply-To: <290893.patch.6fc76199dcbc@nixpkgs.nixlore.dev>
References: <290893@nixpkgs.nixlore.dev> <290893.patch.6fc76199dcbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290893#discussion_r1528745903
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
> @@ -1,27 +1,38 @@
> [...]
> -    url = "https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
> -    hash = "sha256-Mx8UnV4fZSebj9ah650ZqsL/EIJpM6jl8tYmXJZiJpA=";
> +  sources = rec {
> +    x86_64-linux = {
> +      url = "https://web.archive.org/web/20240210075929/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
> +      hash = "sha256-Mx8UnV4fZSebj9ah650ZqsL/EIJpM6jl8tYmXJZiJpA=";
> +    };
> +    aarch64-linux = x86_64-linux;

```suggestion
```

Doesn't work (Exec format error).
