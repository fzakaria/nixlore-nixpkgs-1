From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortanix-sgx-tools: init at 0.5.1
Date: Wed, 30 Oct 2024 09:40:15 +0000
Message-ID: <338280.rc1822226338@nixpkgs.nixlore.dev>
In-Reply-To: <338280.patch.f037bfbe0bc7@nixpkgs.nixlore.dev>
References: <338280@nixpkgs.nixlore.dev> <338280.patch.f037bfbe0bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338280#discussion_r1822226338
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fortanix-sgx-tools/package.nix b/pkgs/by-name/fo/fortanix-sgx-tools/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +  cargoHash = "sha256-jYfsmPwhvt+ccUr4Vwq5q1YzNlxA+Vnpxd4KpWZrYo8=";
> +  meta = {
> +    description = "Tools for building and running enclaves for the Fortanix SGX ABI";
> +    homepage = "https://github.com/fortanix/rust-sgx";
> +    maintainers = [ lib.maintainers.ozwaldorf ];
> +    platforms = [ "x86_64-linux" ];
> +    license = [ lib.licenses.mpl20 ];

```suggestion
    license = lib.licenses.mpl20;
```
