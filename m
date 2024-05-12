From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add beanhub-cli and deps
Date: Sun, 12 May 2024 17:43:38 +0000
Message-ID: <310655.rc1597681958@nixpkgs.nixlore.dev>
In-Reply-To: <310655.patch.9ec842fbf440@nixpkgs.nixlore.dev>
References: <310655@nixpkgs.nixlore.dev> <310655.patch.9ec842fbf440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310655#discussion_r1597681958
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-import/default.nix b/pkgs/development/python-modules/beanhub-import/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "beanhub-import";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-BH+d7cKC83b7T2Z1Xlwpsv3KACo1vDn6v65tElhir/c=";
> +  };
> +
> +  buildInputs = [
> +    poetry-core
> +  ];

```suggestion
  build-system = [
    poetry-core
  ];
```
