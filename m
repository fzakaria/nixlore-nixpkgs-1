From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httptap: init at 0.0.8
Date: Tue, 04 Feb 2025 19:07:26 +0000
Message-ID: <379366.rc1941751457@nixpkgs.nixlore.dev>
In-Reply-To: <379366.patch.c035055fd595@nixpkgs.nixlore.dev>
References: <379366@nixpkgs.nixlore.dev> <379366.patch.c035055fd595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379366#discussion_r1941751457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httptap/package.nix b/pkgs/by-name/ht/httptap/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      hash = "sha256-0dPq0Ldu1m8YZKctFtoUcbQdmx6sqjA8EVhTeMwNWx8=";
> +    })
> +  ];
> +
> +  vendorHash = "sha256-+TtHw2KdeNHCgnMnkxJJ9shqsrlbeTzYwbPH0dJmCjM=";
> +
> +  buildInputs = [
> +    libpcap

I am not sure we actually need this. The program compiles fine without it and doesn't spit any warnings.
