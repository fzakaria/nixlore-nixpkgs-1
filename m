From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nglview: init at 3.1.4
Date: Tue, 11 Mar 2025 22:36:10 +0000
Message-ID: <370257.rc1990212946@nixpkgs.nixlore.dev>
In-Reply-To: <370257@nixpkgs.nixlore.dev>
References: <370257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370257#discussion_r1990212946
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nglview/nglview.nix b/pkgs/development/python-modules/nglview/nglview.nix
> @@ -0,0 +1,77 @@
> [...]
> +    description = "IPython/Jupyter widget to interactively view molecular structures and trajectories";
> +    homepage = "https://github.com/arose/nglview";
> +    license = licenses.mit;
> +    maintainers = [
> +      "Hai Nguyen"
> +      "David A Case"
> +      "Alexander S Rose"
> +    ];

These should be entries from `maintainers/maintainer-list.nix`
