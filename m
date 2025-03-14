From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 14 Mar 2025 15:41:11 +0000
Message-ID: <376176.rc1995800891@nixpkgs.nixlore.dev>
In-Reply-To: <376176.patch.067b299cf976@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.patch.067b299cf976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r1995800891
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/friendly-traceback/default.nix b/pkgs/development/python-modules/friendly-traceback/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    asttokens
> +    executing
> +    pure-eval
> +    stack-data
> +    six
> +  ];
> +
> +  doCheck = false;

The project has tests, are they not shipped in the pypi sdist?

If not can we fetch the project from git instead? I noticed it does not have tags, so maybe file an issue about that.
