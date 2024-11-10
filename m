From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyfetch: init at 0.2
Date: Sun, 10 Nov 2024 12:18:09 +0000
Message-ID: <354927.rc1835678462@nixpkgs.nixlore.dev>
In-Reply-To: <354927.rc1835628261@nixpkgs.nixlore.dev>
References: <354927@nixpkgs.nixlore.dev> <354927.rc1835628261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354927#discussion_r1835678462
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyfetch/package.nix b/pkgs/by-name/ti/tinyfetch/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  buildInputs = [ gcc ];
> +
> +  buildPhase = ''
> +    cd $src/src
> +    mkdir -p $out/bin
> +    gcc tinyfetch.c -o $out/bin/tinyfetch

If upstream considers it as ideal (https://github.com/abrik1/tinyfetch/blob/main/Makefile#L4) I don't think we have to do more about it.
