From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aflplusplus: 4.21c -> 4.31c
Date: Tue, 11 Feb 2025 09:35:19 +0000
Message-ID: <380929.rc1950512029@nixpkgs.nixlore.dev>
In-Reply-To: <380929.patch.aeae0a1f189c@nixpkgs.nixlore.dev>
References: <380929@nixpkgs.nixlore.dev> <380929.patch.aeae0a1f189c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380929#discussion_r1950512029
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aflplusplus/qemu.nix b/pkgs/tools/security/aflplusplus/qemu.nix
> @@ -25,9 +25,10 @@ stdenv.mkDerivation {
> [...]
>      repo = "qemuafl";
> -    # rev origin: https://github.com/AFLplusplus/AFLplusplus/blob/v4.21c/qemu_mode/QEMUAFL_VERSION
> -    rev = "a6f0632a65e101e680dd72643a6128dd180dff72";
> -    sha256 = "sha256-4kaQA5KDUqkK+fbjHg47lxZHRN8JrfSC2zdjrbMbDPo=";
> +    # Use a fixed qemuafl version instead of the one in https://github.com/AFLplusplus/AFLplusplus/blob/v4.31c/qemu_mode/QEMUAFL_VERSION.
> +    # See: https://github.com/AFLplusplus/AFLplusplus/issues/2296.
> +    rev = "ef1cd9a8cb1522c918faab42805216f9a4054dda";
> +    sha256 = "sha256-tbKDnDoBtFhvtE9nbi9XuHPuFuGezUFngnw4pJyKFgY=";

```suggestion
    hash = "sha256-tbKDnDoBtFhvtE9nbi9XuHPuFuGezUFngnw4pJyKFgY=";
```
