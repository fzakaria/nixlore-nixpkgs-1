From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep-search: init at 1.1.0
Date: Fri, 07 Mar 2025 23:47:40 +0000
Message-ID: <385804.rc1985853239@nixpkgs.nixlore.dev>
In-Reply-To: <385804.r2668638811@nixpkgs.nixlore.dev>
References: <385804@nixpkgs.nixlore.dev> <385804.r2668638811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385804#discussion_r1985853239
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semgrep-search/default.nix b/pkgs/development/python-modules/semgrep-search/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    rich
> +    ruamel-yaml
> +    semver
> +    tinydb
> +    tomli
> +  ];
> +
> +  nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
