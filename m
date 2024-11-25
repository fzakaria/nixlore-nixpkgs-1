From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.weasyprint: 62.3 -> 63.0
Date: Mon, 25 Nov 2024 11:42:50 +0000
Message-ID: <355224.rc1856465104@nixpkgs.nixlore.dev>
In-Reply-To: <355224.rc1856348765@nixpkgs.nixlore.dev>
References: <355224@nixpkgs.nixlore.dev> <355224.rc1856348765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355224#discussion_r1856465104
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinyhtml5/default.nix b/pkgs/development/python-modules/tinyhtml5/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  build-system = [ flit-core ];
> +  dependencies = [ webencodings ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = with lib; {
> +    description = "A tiny HTML5 parser";

This is a literal copy of upstreams github repo description. I prefer not to editorialize them. 

If if I was looking to nit-pick on this, maybe the description in `pyproject.toml` would be a better choice.
