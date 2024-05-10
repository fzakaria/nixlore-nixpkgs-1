From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-find-repos: init at 2.1.0
Date: Fri, 10 May 2024 14:10:58 +0000
Message-ID: <310098.rc1596805672@nixpkgs.nixlore.dev>
In-Reply-To: <310098.patch.ae29391886a6@nixpkgs.nixlore.dev>
References: <310098@nixpkgs.nixlore.dev> <310098.patch.ae29391886a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310098#discussion_r1596805672
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-find-repos/default.nix b/pkgs/development/python-modules/git-find-repos/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "acroz";
> +    repo = "git-find-repos";
> +    rev = version;
> +    sha256 = "sha256-4TuZlt6XH4//DBHPuIMl/i3Tp6Uft62dGCTAuZ2rseE=";
> +  };
> +
> +  build-system = [setuptools-scm];

```suggestion
  build-system = [ setuptools-scm ];
```

It's better to format with `nixfmt-rfc-style` that compliants with RFC 0166 (ref: https://github.com/NixOS/rfcs/pull/166).
