From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinxcontrib-jinjadomain: init at 0.5.1
Date: Wed, 04 Dec 2024 09:42:39 +0000
Message-ID: <335822.rc1869079694@nixpkgs.nixlore.dev>
In-Reply-To: <335822.patch.08ffc80b0b2d@nixpkgs.nixlore.dev>
References: <335822@nixpkgs.nixlore.dev> <335822.patch.08ffc80b0b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335822#discussion_r1869079694
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  dependencies = [ sphinx ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  #no test
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "sphinxcontrib" ];

```suggestion
  pythonImportsCheck = [ "sphinxcontrib.jinjadomain" ];
```
