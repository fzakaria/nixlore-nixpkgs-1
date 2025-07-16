From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Wed, 16 Jul 2025 11:40:29 +0000
Message-ID: <419149.rc2210128052@nixpkgs.nixlore.dev>
In-Reply-To: <419149.patch.ca88da9ce3d7@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev> <419149.patch.ca88da9ce3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#discussion_r2210128052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -66,6 +66,9 @@
>    and called `setup.py` from the source tree, which is deprecated.
>    The modern alternative is to configure `pyproject = true` with `build-system = [ setuptools ]`.
>  
> +- `searx` was updated to use `envsubst` instead of `sed` for parsing config environment variables.
> +  For information on how to migrate see the [usage](https://github.com/a8m/envsubst) of `envsubst` and view the updated examples.

```suggestion
```
I don't think that this is a detail people need to know but I like the example idea from rnhmjoj very much and would rather want to have that here instead.

We should probably use the `server.secret_key = "@SEARX_SECRET_KEY@"` setting as an example as I expect most if not all configurations to use that.
