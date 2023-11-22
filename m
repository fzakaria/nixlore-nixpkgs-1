From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustpython: 0.2.0 -> 0.3.0
Date: Wed, 22 Nov 2023 16:06:39 +0000
Message-ID: <269228.rc1402333797@nixpkgs.nixlore.dev>
In-Reply-To: <269228.patch.f99f9ced56cd@nixpkgs.nixlore.dev>
References: <269228@nixpkgs.nixlore.dev> <269228.patch.f99f9ced56cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269228#discussion_r1402333797
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/rustpython/default.nix b/pkgs/development/interpreters/python/rustpython/default.nix
> @@ -9,28 +9,30 @@
> [...]
> -      "rustpython-doc-0.1.0" = "sha256-4xBiV1FcYA05cWs9fQV+OklZEU1VZunhCo9deOSWPe8=";
> +      "rustpython-ast-0.3.0" = "sha256-5IR/G6Y9OE0+gTvU1iTob0TxfiV3O9elA/0BUy2GA8g=";
> +      "rustpython-doc-0.3.0" = "sha256-34ERuLFKzUD9Xmf1zlafe42GLWZfUlw17ejf/NN6yH4=";
> +      "unicode_names2-0.6.0" = "sha256-eWg9+ISm/vztB0KIdjhq5il2ZnwGJQCleCYfznCI3Wg=";
>      };
>    };
>  
>    patches = [

Remove the `patches` section completely if there is no patch needed.
