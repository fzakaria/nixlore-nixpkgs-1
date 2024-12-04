From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jinja2-strcase: init at 0.0.2
Date: Wed, 04 Dec 2024 09:00:00 +0000
Message-ID: <332802.rc1869002939@nixpkgs.nixlore.dev>
In-Reply-To: <332802.patch.8481559208eb@nixpkgs.nixlore.dev>
References: <332802@nixpkgs.nixlore.dev> <332802.patch.8481559208eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332802#discussion_r1869002939
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-strcase/default.nix b/pkgs/development/python-modules/jinja2-strcase/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeCheckInputs = [
> +    freezegun
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "jinja2_strcase" ];
> +
> +  doCheck = false;

```suggestion
  doCheck = false; # no tests
```
