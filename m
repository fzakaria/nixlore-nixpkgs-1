From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manim: 0.18.0.post0 -> 0.18.1
Date: Mon, 29 Apr 2024 06:38:05 +0000
Message-ID: <307474.rc1582597660@nixpkgs.nixlore.dev>
In-Reply-To: <307474.rc1582453503@nixpkgs.nixlore.dev>
References: <307474@nixpkgs.nixlore.dev> <307474.rc1582453503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307474#discussion_r1582597660
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
> @@ -36,25 +37,29 @@
> [...]
> -    hash = "sha256-WZR95swapT2Fbu6mbuHLjMu3Okq/wKFabzN7xpZw0/g=";
> +    hash = "sha256-YOveWGukizXvEUOhId7UDJema64ypbg7w06JzrTsKjw=";
>    };
>  
> -  nativeBuildInputs = [ pdm-backend pythonRelaxDepsHook ];
> +  build-system = [
> +    hatchling
> +    pdm-backend

Done !
