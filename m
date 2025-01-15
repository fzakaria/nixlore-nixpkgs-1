From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chakracore: init chakracore at 1.13.0.0-unstable-2024-08-01
Date: Wed, 15 Jan 2025 12:57:38 +0000
Message-ID: <374045.rc1916609463@nixpkgs.nixlore.dev>
In-Reply-To: <374045.patch.e904d96706f6@nixpkgs.nixlore.dev>
References: <374045@nixpkgs.nixlore.dev> <374045.patch.e904d96706f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374045#discussion_r1916609463
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chakracore/package.nix b/pkgs/by-name/ch/chakracore/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  installCheckPhase = ''
> +    echo 'console.log("Hello, ChakraCore.");' > test.js
> +    $out/bin/ch test.js
> +  '';
> +
> +  meta = {
> +    description = "ChakraCore is an open source Javascript engine with a C API";

```suggestion
    description = "Open source Javascript engine with a C API";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
