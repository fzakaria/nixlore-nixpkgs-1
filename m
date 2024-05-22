From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lang: init at 0.3.1-alpha
Date: Wed, 22 May 2024 19:56:40 +0000
Message-ID: <313747.rc1610570446@nixpkgs.nixlore.dev>
In-Reply-To: <313747.patch.c2bb21e8d1a2@nixpkgs.nixlore.dev>
References: <313747@nixpkgs.nixlore.dev> <313747.patch.c2bb21e8d1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313747#discussion_r1610570446
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "Amber";
> +    rev = version;
> +    hash = "sha256-VSlLPgoi+KPnUQJEb6m0VZQVs1zkxEnfqs3fAp8m1o4=";
> +  };
> +
> +  cargoHash = "sha256-NzcyX/1yeFcI80pNxx/OTkaI82qyQFJW8U0vPbqSU7g=";
> +
> +  doCheck = false;

Tests not passing, hopefully a new release soon (last was 7 months ago) that fixes it.
