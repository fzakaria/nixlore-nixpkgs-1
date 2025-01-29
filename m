From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.weasyprint: 62.3 -> 63.0
Date: Wed, 29 Jan 2025 00:05:20 +0000
Message-ID: <355224.rc1933027253@nixpkgs.nixlore.dev>
In-Reply-To: <355224.rc1856348765@nixpkgs.nixlore.dev>
References: <355224@nixpkgs.nixlore.dev> <355224.rc1856348765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355224#discussion_r1933027253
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

It ended up in staging with the indefinite article included, after this very important issue had blocked this PR for two months FYI:

https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/python-modules/tinyhtml5/default.nix
