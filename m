From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ssh3: init at 0.1.7, nixos/ssh3: init
Date: Wed, 17 Apr 2024 21:13:45 +0000
Message-ID: <274704.rc1569563762@nixpkgs.nixlore.dev>
In-Reply-To: <274704.patch.fb47bb5cfe80@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev> <274704.patch.fb47bb5cfe80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704#discussion_r1569563762
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh3/package.nix b/pkgs/by-name/ss/ssh3/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [
> +    libxcrypt
> +  ];
> +
> +  vendorHash = "sha256-VUNvb7m1nnH+mXUsnIKyPKJEVSMXBAaS4ihi5DZeFiI=";
> +
> +  ldflags = [ "-s" "-w" ];
> +

Maybe add the nixos test as a `passthru.tests` ?
