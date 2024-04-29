From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jtdx: init at unstable-2022-03-01
Date: Mon, 29 Apr 2024 14:51:41 +0000
Message-ID: <307230.rc1583222164@nixpkgs.nixlore.dev>
In-Reply-To: <307230.patch.14cc4c8b5f26@nixpkgs.nixlore.dev>
References: <307230@nixpkgs.nixlore.dev> <307230.patch.14cc4c8b5f26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307230#discussion_r1583222164
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jt/jtdx/package.nix b/pkgs/by-name/jt/jtdx/package.nix
> @@ -0,0 +1,15 @@
> [...]
> +  src = fetchgit {
> +    url = "https://github.com/jtdx-project/jtdx.git";
> +    rev = "2a0e2bea8c66c9ca94d2ea8034cf83a68cfa40eb";
> +    hash = "sha256-5KlFBlzG3hKFFGO37c+VN+FvZKSnTQXvSorB+Grns8w=";
> +  };
> +  buildInputs = old.buildInputs ++ [ qt5.qtwebsockets ];
> +  meta = {
> +    description = "wsjtx fork with some extra features";

It would be helpful to also include: `meta.homepage` since thats different than `wsjtx`
