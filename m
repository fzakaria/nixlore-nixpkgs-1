From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add beanhub-cli and deps
Date: Sun, 12 May 2024 17:45:19 +0000
Message-ID: <310655.rc1597682200@nixpkgs.nixlore.dev>
In-Reply-To: <310655.patch.9438b410295c@nixpkgs.nixlore.dev>
References: <310655@nixpkgs.nixlore.dev> <310655.patch.9438b410295c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310655#discussion_r1597682200
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-forms/default.nix b/pkgs/development/python-modules/beanhub-forms/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pydantic
> +    pyyaml
> +    wtforms
> +    jinja2
> +  ];

```suggestion
  dependencies = [
    jinja2
    pydantic
    pyyaml
    wtforms
  ];
```
