From: "Keyruu" <Keyruu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-proxy: init at 0.7.0
Date: Tue, 10 Jun 2025 07:41:27 +0000
Message-ID: <411908.rc2137146354@nixpkgs.nixlore.dev>
In-Reply-To: <411908.rc2135809153@nixpkgs.nixlore.dev>
References: <411908@nixpkgs.nixlore.dev> <411908.rc2135809153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411908#discussion_r2137146354
X-GitHub-Login: Keyruu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-proxy/package.nix b/pkgs/by-name/mc/mcp-proxy/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  build-system = [ python3Packages.setuptools ];
> +
> +  dependencies = with python3Packages; [
> +    uvicorn
> +    mcp
> +  ];
> +

Oh because these are `dev-dependencies` in the `pyproject.toml`?
