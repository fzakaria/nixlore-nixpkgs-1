From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-find-repos: init at 2.1.0
Date: Fri, 10 May 2024 12:46:51 +0000
Message-ID: <310098.rc1596710074@nixpkgs.nixlore.dev>
In-Reply-To: <310098.patch.ae29391886a6@nixpkgs.nixlore.dev>
References: <310098@nixpkgs.nixlore.dev> <310098.patch.ae29391886a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310098#discussion_r1596710074
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-find-repos/default.nix b/pkgs/development/python-modules/git-find-repos/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-4TuZlt6XH4//DBHPuIMl/i3Tp6Uft62dGCTAuZ2rseE=";
> +  };
> +
> +  build-system = [setuptools-scm];
> +
> +  meta = with lib; {
> +    description = "A simple CLI tool for finding git repositories.";

```suggestion
    description = "A simple CLI tool for finding git repositories";
```

> Not end with a period (or any punctuation for that matter).

ref: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

You should not end it with a period.
