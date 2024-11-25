From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.weasyprint: 62.3 -> 63.0
Date: Mon, 25 Nov 2024 10:38:32 +0000
Message-ID: <355224.rc1856348765@nixpkgs.nixlore.dev>
In-Reply-To: <355224.r2458019022@nixpkgs.nixlore.dev>
References: <355224@nixpkgs.nixlore.dev> <355224.r2458019022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355224#discussion_r1856348765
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

```suggestion
    description = "Tiny HTML5 parser";
```
