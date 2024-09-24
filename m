From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Tue, 24 Sep 2024 17:32:45 +0000
Message-ID: <308097.rc1773763777@nixpkgs.nixlore.dev>
In-Reply-To: <308097.rc1773694174@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev> <308097.rc1773694174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#discussion_r1773763777
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
> @@ -1,34 +1,154 @@
> [...]
> +    repo = "ALVR";
> +    rev = "refs/tags/v${version}";
> +    fetchSubmodules = true; #TODO devendor openvr
> +    hash = "sha256-zqeh9U0A/KHlRieq9Lf+7f04K3JG/vpE2gZ916ReXLc=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Well, that solves that! :)
