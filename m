From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: init at 1.2.0
Date: Sat, 21 Jun 2025 14:12:50 +0000
Message-ID: <414976.rc2160048379@nixpkgs.nixlore.dev>
In-Reply-To: <414976.rc2160044930@nixpkgs.nixlore.dev>
References: <414976@nixpkgs.nixlore.dev> <414976.rc2160044930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414976#discussion_r2160048379
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    tag = version;
> +    hash = "sha256-2yrim4pr8cgIh/FBuGIuK+ycwImpMiz+m21H5qYARmU=";
> +  };
> +
> +  npmDepsHash = "sha256-fi4e79Bk1LC/LizBJ+EhCjDzLR5ZocgVyWbSXsEJKdw=";
> +  nativeBuildInputs = [ esbuild ];
> +  # fix the dependency on google fonts
> +  patches = [ ./dep.patch ];

could do that i think, is there an advantage to that over using nix patches?
