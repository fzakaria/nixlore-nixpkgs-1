From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxgw-fusionkai: init at 24.134
Date: Sun, 01 Sep 2024 11:15:04 +0000
Message-ID: <335959.rc1740075740@nixpkgs.nixlore.dev>
In-Reply-To: <335959.patch.4c69704fadc2@nixpkgs.nixlore.dev>
References: <335959@nixpkgs.nixlore.dev> <335959.patch.4c69704fadc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335959#discussion_r1740075740
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxgw-fusionkai/package.nix b/pkgs/by-name/lx/lxgw-fusionkai/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-pEISoFEsv8SJOGa2ud/nV1yvl8T9kakfKENu3mfYA5A=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/fonts/truetype
> +    mv *.ttf $out/share/fonts/truetype

We can use the `install` command, as in `pkgs/data/fonts/cascadia-code/default.nix`
