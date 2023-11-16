From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.llm: init at version 0.12
Date: Thu, 16 Nov 2023 11:00:49 +0000
Message-ID: <264835.rc1395524799@nixpkgs.nixlore.dev>
In-Reply-To: <264835.patch.fb32415b769e@nixpkgs.nixlore.dev>
References: <264835@nixpkgs.nixlore.dev> <264835.patch.fb32415b769e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264835#discussion_r1395524799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +      pyyaml
> +      setuptools # for pkg_resources
> +      sqlite-migrate
> +      sqlite-utils
> +    ];
> +
> +    nativeCheckInputs = with python3.pkgs; [
> +      black

```suggestion
```
linter can just fail on updates and we really do not care
