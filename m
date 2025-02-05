From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delineate: init at 0.1.0
Date: Wed, 05 Feb 2025 19:05:03 +0000
Message-ID: <378882.rc1943522075@nixpkgs.nixlore.dev>
In-Reply-To: <378882.patch.3df1bef9a3d7@nixpkgs.nixlore.dev>
References: <378882@nixpkgs.nixlore.dev> <378882.patch.3df1bef9a3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378882#discussion_r1943522075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delineate/package.nix b/pkgs/by-name/de/delineate/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    gtksourceview5
> +    libadwaita
> +    rustc
> +    webkitgtk_6_0
> +  ];
> +
> +  postInstall = ''
> +    ln -s ${d3-graphviz}/lib/node_modules/d3-graphviz $out/src/delineate/graph_view/d3-graphviz

Having $out/src is really dirty
