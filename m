From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php84Packages.composer: 2.8.1 -> 2.8.4
Date: Fri, 10 Jan 2025 17:36:29 +0000
Message-ID: <372696.rc1910704543@nixpkgs.nixlore.dev>
In-Reply-To: <372696.patch.097aafd75d76@nixpkgs.nixlore.dev>
References: <372696@nixpkgs.nixlore.dev> <372696.patch.097aafd75d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372696#discussion_r1910704543
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -86,7 +97,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>      outputHashMode = "recursive";
>      outputHashAlgo = "sha256";
> -    outputHash = "sha256-FfFwx5E2LVDSqo2P31fqtvk2P30XnTm+TUqhNSHTt/M=";
> +    outputHash = "sha256-RuHBpfU/QDIsVG5WvqfZqEiXStdtATyjyKmModR4PJQ=";

When building this locally I get:
```
error: hash mismatch in fixed-output derivation '/nix/store/v80nb8gymjpn5k9li4ssza4b3qihnkmr-composer-vendor-2.8.4.drv':
         specified: sha256-RuHBpfU/QDIsVG5WvqfZqEiXStdtATyjyKmModR4PJQ=
            got:    sha256-McyO3Z4PSyC6LiWt8rsXziAIbEqOhiaT77gUdzZ6tzw=
```
