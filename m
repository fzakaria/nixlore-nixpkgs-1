From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket,racket-minimal: 8.11 -> 8.11.1
Date: Thu, 30 Nov 2023 07:54:31 +0000
Message-ID: <271131.rc1410277609@nixpkgs.nixlore.dev>
In-Reply-To: <271131.patch.cda93e08b20f@nixpkgs.nixlore.dev>
References: <271131@nixpkgs.nixlore.dev> <271131.patch.cda93e08b20f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271131#discussion_r1410277609
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
> @@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
>      }
>    )) {
>      name = "${pname}-${version}";
> -    sha256 = "sha256-lIrXmTyTnk7n54zOvl7qN8CkbiKgYj66k3fgEolk93w=";
> +    sha256 = "sha256-5ZqwMLkqeONYnsQFxdJfpRdojCCZAjO9aMs0Vo1lTAU=";

```suggestion
    hash = "sha256-5ZqwMLkqeONYnsQFxdJfpRdojCCZAjO9aMs0Vo1lTAU=";
```
