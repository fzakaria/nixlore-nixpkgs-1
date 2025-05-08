From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Pacakges.fenics-dolfinx: init at 0.9.0.post1
Date: Thu, 08 May 2025 00:06:28 +0000
Message-ID: <404613.rc2078683592@nixpkgs.nixlore.dev>
In-Reply-To: <404613.patch.2bbc507c013b@nixpkgs.nixlore.dev>
References: <404613@nixpkgs.nixlore.dev> <404613.patch.2bbc507c013b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404613#discussion_r2078683592
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics-dolfinx/default.nix b/pkgs/development/python-modules/fenics-dolfinx/default.nix
> @@ -0,0 +1,206 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "fenics";
> +      repo = "dolfinx";
> +      tag = "v${finalAttrs.version}";
> +      hash = "sha256-4IIx7vUZeDwOGVdyC2PBvfhVjrmGZeVQKAwgDYScbY0=";
> +    };
> +
> +    preConfigure = "cd cpp";

Always use multi line strings.
