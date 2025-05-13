From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.hf-xet: 1.1.0 -> 1.1.2
Date: Tue, 13 May 2025 10:04:40 +0000
Message-ID: <406587.rc2086432409@nixpkgs.nixlore.dev>
In-Reply-To: <406587.patch.d51f030f1a8d@nixpkgs.nixlore.dev>
References: <406587@nixpkgs.nixlore.dev> <406587.patch.d51f030f1a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406587#discussion_r2086432409
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hf-xet/default.nix b/pkgs/development/python-modules/hf-xet/default.nix
> @@ -28,7 +28,7 @@ buildPythonPackage rec {
>        src
>        sourceRoot
>        ;
> -    hash = "sha256-D6R2FFGDKB4VgMkflF441Ki8o1RCwBoumQ4oeNL/fnc=";
> +    hash = "sha256-qZUkHhE2lE+wNQkOPNuMoCUHcilwzRd0UG5JHC0vb+M=";
>    };

`meta.homepage` leads to a 404; did you mean https://github.com/huggingface/xet-core/tree/main/hf_xet?
