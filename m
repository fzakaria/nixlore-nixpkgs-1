From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: init at v0.3.0
Date: Wed, 16 Apr 2025 21:49:52 +0000
Message-ID: <399316.rc2047817813@nixpkgs.nixlore.dev>
In-Reply-To: <399316.patch.f65abc7ce47c@nixpkgs.nixlore.dev>
References: <399316@nixpkgs.nixlore.dev> <399316.patch.f65abc7ce47c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399316#discussion_r2047817813
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrkflw/package.nix b/pkgs/by-name/wr/wrkflw/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    docker
> +  ];
> +
> +  doCheck = false;

could you add a comment for why the checks are disabled
