From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Tue, 12 Mar 2024 14:30:19 +0000
Message-ID: <292527.rc1521575096@nixpkgs.nixlore.dev>
In-Reply-To: <292527.rc1521503835@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.rc1521503835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1521575096
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +  ];
> +
> +  appendRunpaths = map (pkg: "${lib.getLib pkg}/lib") glLibs ++ [ "${placeholder "out"}/lib/tana" ];

NixOS 23.11, building the package with `nix-build -A`.

Never used nix outside of NixOS :(
