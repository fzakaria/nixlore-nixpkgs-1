From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnuradio3_8: remove
Date: Tue, 24 Dec 2024 08:29:36 +0000
Message-ID: <356976.rc1896537407@nixpkgs.nixlore.dev>
In-Reply-To: <356976.patch.c405f45fc0a1@nixpkgs.nixlore.dev>
References: <356976@nixpkgs.nixlore.dev> <356976.patch.c405f45fc0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356976#discussion_r1896537407
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/osmosdr/default.nix b/pkgs/development/gnuradio-modules/osmosdr/default.nix
> @@ -72,8 +61,7 @@ in mkDerivation {
>        python.pkgs.numpy
>        python.pkgs.pybind11
>    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    darwin.apple_sdk.frameworks.IOKit
> -    darwin.apple_sdk.frameworks.Security
> +    apple-sdk

```suggestion
```
