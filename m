From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.topojson: init at 1.9; rdp,python312Package.simplification: init
Date: Thu, 25 Jul 2024 17:03:19 +0000
Message-ID: <329928.rc1691834787@nixpkgs.nixlore.dev>
In-Reply-To: <329928.patch.74c69266e466@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev> <329928.patch.74c69266e466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928#discussion_r1691834787
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplification/default.nix b/pkgs/development/python-modules/simplification/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    cython
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +  pythonImportCheck = "simplification";
> +
> +  meta = {
> +    description = "Very fast Python line simplification using either the RDP or Visvalingam-Whyatt algorithm implemented in Rust";

```suggestion
    changelog = "https://github.com/urschrei/simplification/releases/tag/v0.7.12";
    description = "Very fast Python line simplification using either the RDP or Visvalingam-Whyatt algorithm implemented in Rust";
```
and for the others too
