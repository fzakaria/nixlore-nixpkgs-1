From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inv-sig-helper: init at 0-unstable-2024-08-17
Date: Sun, 08 Sep 2024 00:03:13 +0000
Message-ID: <340384.rc1749008413@nixpkgs.nixlore.dev>
In-Reply-To: <340384.patch.174a21e26a81@nixpkgs.nixlore.dev>
References: <340384@nixpkgs.nixlore.dev> <340384.patch.174a21e26a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340384#discussion_r1749008413
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inv-sig-helper/package.nix b/pkgs/by-name/in/inv-sig-helper/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    [ openssl ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.SystemConfiguration
> +    ];
> +
> +  meta = {
> +    description = "a Rust service that decrypts YouTube signatures and manages player information";

```suggestion
    description = "Rust service that decrypts YouTube signatures and manages player information";
```
