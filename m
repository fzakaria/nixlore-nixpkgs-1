From: "technobaboo" <technobaboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wivrn: init at 0.15
Date: Wed, 10 Apr 2024 11:30:31 +0000
Message-ID: <299830.rc1559279677@nixpkgs.nixlore.dev>
In-Reply-To: <299830.rc1556006197@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev> <299830.rc1556006197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830#discussion_r1559279677
X-GitHub-Login: technobaboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    cmake
> +    cudaPackages.cuda_nvcc
> +    git
> +    pkg-config
> +    python3
> +  ];
> +
> +  buildInputs = [

agreed, making this change made it work for me
