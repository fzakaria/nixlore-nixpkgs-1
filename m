From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgxs-tools: init at version 0.8.6
Date: Wed, 30 Oct 2024 09:42:09 +0000
Message-ID: <338282.rc1822229537@nixpkgs.nixlore.dev>
In-Reply-To: <338282.patch.3e332e4f1035@nixpkgs.nixlore.dev>
References: <338282@nixpkgs.nixlore.dev> <338282.patch.3e332e4f1035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338282#discussion_r1822229537
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgxs-tools/package.nix b/pkgs/by-name/sg/sgxs-tools/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +  cargoHash = "sha256-vtuOCLo7qBOfqMynykqf9folmlETx3or35+CuTurh3s=";
> +  meta = {
> +    description = "Utilities for working with the SGX stream format";
> +    homepage = "https://github.com/fortanix/rust-sgx";
> +    maintainers = [ lib.maintainers.ozwaldorf ];
> +    platforms = [ "x86_64-linux" ];
> +    license = [ lib.licenses.mpl20 ];

```suggestion
    license = lib.licenses.mpl20;
```
