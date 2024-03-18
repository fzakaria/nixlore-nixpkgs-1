From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 18 Mar 2024 09:17:31 +0000
Message-ID: <295646.rc1528150881@nixpkgs.nixlore.dev>
In-Reply-To: <295646.r1942360768@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.r1942360768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1528150881
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-application_1/default.nix b/pkgs/development/python-modules/craft-application_1/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    craft-providers
> +    pydantic-yaml_0
> +    pyyaml
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;

```suggestion
```
This shouldn't be needed anymore, see https://github.com/NixOS/nixpkgs/commit/8056f9250ce8b7f9bdf0ccdc6c7a6808ae8f1be9
