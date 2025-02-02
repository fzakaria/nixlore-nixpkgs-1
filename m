From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delineate: init at 0.1.0
Date: Sun, 02 Feb 2025 21:19:19 +0000
Message-ID: <378882.rc1938582138@nixpkgs.nixlore.dev>
In-Reply-To: <378882.patch.3df1bef9a3d7@nixpkgs.nixlore.dev>
References: <378882@nixpkgs.nixlore.dev> <378882.patch.3df1bef9a3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378882#discussion_r1938582138
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delineate/package.nix b/pkgs/by-name/de/delineate/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    # https://github.com/SeaDve/Delineate/blob/v0.1.0/data/graph_view/index.html#L10-L11
> +    npmPruneFlags = "--include=dev";
> +
> +    meta = {
> +      description = "Graphviz DOT rendering and animated transitions using D3";
> +      homepage = "https://github.com/magjac/d3-graphviz";
> +      license = lib.licenses.bsd3;
> +    };

I'm not sure the meta section is really necessary if this is just a helper package
