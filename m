From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2: switch to apple-sdk_11
Date: Tue, 12 Nov 2024 08:34:22 +0000
Message-ID: <355344.rc1837678776@nixpkgs.nixlore.dev>
In-Reply-To: <355344.patch.97e7b8bed53b@nixpkgs.nixlore.dev>
References: <355344@nixpkgs.nixlore.dev> <355344.patch.97e7b8bed53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355344#discussion_r1837678776
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>      nghttp3
>      quictls
>    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    CoreServices
> +    apple-sdk_15

```suggestion
```
