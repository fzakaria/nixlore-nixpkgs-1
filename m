From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctags-lsp: init at 0.6.1
Date: Wed, 29 Jan 2025 13:53:59 +0000
Message-ID: <377695.rc1933924657@nixpkgs.nixlore.dev>
In-Reply-To: <377695.rc1933907452@nixpkgs.nixlore.dev>
References: <377695@nixpkgs.nixlore.dev> <377695.rc1933907452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377695#discussion_r1933924657
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctags-lsp/package.nix b/pkgs/by-name/ct/ctags-lsp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "netmute";
> +    repo = "ctags-lsp";
> +    tag = "v${version}";
> +    hash = "sha256-wSccfhVp1PDn/gj46r8BNskEuBuRIx1wydYAW1PV4cg=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +

Thank you for suggestions!
