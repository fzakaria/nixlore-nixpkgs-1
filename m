From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liboqs-rust: init at 0.10.1
Date: Sat, 12 Apr 2025 18:38:29 +0000
Message-ID: <398124.rc2040717591@nixpkgs.nixlore.dev>
In-Reply-To: <398124.patch.f4c2e7519c28@nixpkgs.nixlore.dev>
References: <398124@nixpkgs.nixlore.dev> <398124.patch.f4c2e7519c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398124#discussion_r2040717591
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liboqs-rust/package.nix b/pkgs/by-name/li/liboqs-rust/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +  BINDGEN_EXTRA_CLANG_ARGS = "-I${liboqs.dev}/include";
> +  LIBOQS_NO_VENDOR = "1";
> +  PKG_CONFIG_PATH = "${liboqs.dev}/lib/pkgconfig";
> +
> +  meta = {
> +    description = "Rust bindings for liboqs, a library for quantum-resistant cryptography";
> +    homepage = "https://github.com/open-quantum-safe/liboqs-rust";

```suggestion
    homepage = "https://github.com/open-quantum-safe/liboqs-rust";
    changelog = "https://github.com/open-quantum-safe/liboqs-rust/releases/tag/v${finalAttrs.version}";
```
