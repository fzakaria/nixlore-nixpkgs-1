From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Thu, 09 May 2024 04:35:36 +0000
Message-ID: <310156.rc1594952282@nixpkgs.nixlore.dev>
In-Reply-To: <310156.rc1594948470@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.rc1594948470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1594952282
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    makeWrapper
> +    rsync
> +  ];
> +
> +  buildInputs = [
> +    temurin-jre-bin
> +  ];
> +

This should be put in nativeBuildInputs.
