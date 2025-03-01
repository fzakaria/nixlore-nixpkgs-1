From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prefect: init at 3.2.7
Date: Sat, 01 Mar 2025 11:25:07 +0000
Message-ID: <384484.rc1976390170@nixpkgs.nixlore.dev>
In-Reply-To: <384484.rc1970835688@nixpkgs.nixlore.dev>
References: <384484@nixpkgs.nixlore.dev> <384484.rc1970835688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384484#discussion_r1976390170
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-humanize-extension/default.nix b/pkgs/development/python-modules/jinja2-humanize-extension/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    humanize
> +    jinja2
> +  ];
> +
> +  pythonImportsCheck = [

I've added nativeCheckInputs pytestCheckHook on line 36.
the tests are passing. did I misunderstand your intent ?
