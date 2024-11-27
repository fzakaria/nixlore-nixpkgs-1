From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.weasyprint: 62.3 -> 63.0
Date: Wed, 27 Nov 2024 11:11:02 +0000
Message-ID: <355224.rc1860470914@nixpkgs.nixlore.dev>
In-Reply-To: <355224.rc1856348765@nixpkgs.nixlore.dev>
References: <355224@nixpkgs.nixlore.dev> <355224.rc1856348765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355224#discussion_r1860470914
X-GitHub-Login: SuperSandro2000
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

That is written in the contributing guide and we had several treewide PRs already fixing this, so it is not out of my nitpicking.
