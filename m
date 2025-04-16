From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: init at v0.3.0
Date: Wed, 16 Apr 2025 23:23:44 +0000
Message-ID: <399316.rc2047922515@nixpkgs.nixlore.dev>
In-Reply-To: <399316.rc2047918606@nixpkgs.nixlore.dev>
References: <399316@nixpkgs.nixlore.dev> <399316.rc2047918606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399316#discussion_r2047922515
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrkflw/package.nix b/pkgs/by-name/wr/wrkflw/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  buildInputs = [
> +    docker
> +  ];
> +
> +  # Tests require docker daemon running
> +  doCheck = false;
> +

Can you give me context about this please?
