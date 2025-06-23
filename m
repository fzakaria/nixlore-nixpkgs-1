From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: init at 0.7.0
Date: Mon, 23 Jun 2025 12:01:11 +0000
Message-ID: <418547.rc2161449476@nixpkgs.nixlore.dev>
In-Reply-To: <418547.rc2160195501@nixpkgs.nixlore.dev>
References: <418547@nixpkgs.nixlore.dev> <418547.rc2160195501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418547#discussion_r2161449476
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    mdx.bin
> +  ];
> +
> +  # Error: Library "mdx.top" not found.
> +  doCheck = false;

Great, thank you. That worked.
