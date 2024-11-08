From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno-cli: init at 1.34.2, bruno: 1.34 -> 1.34.2
Date: Fri, 08 Nov 2024 05:37:29 +0000
Message-ID: <354339.rc1833728997@nixpkgs.nixlore.dev>
In-Reply-To: <354339.patch.3649bd752c8d@nixpkgs.nixlore.dev>
References: <354339@nixpkgs.nixlore.dev> <354339.patch.3649bd752c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354339#discussion_r1833728997
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --prefix NODE_PATH : $out/lib/node_modules
> +  '';
> +
> +  buildInputs = bruno.buildInputs ++ [ ];
> +
> +  ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
> +
> +}

Missing meta
