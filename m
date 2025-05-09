From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add instructions to load development utilities
Date: Fri, 09 May 2025 21:27:18 +0000
Message-ID: <405658.rc2082521480@nixpkgs.nixlore.dev>
In-Reply-To: <405658.patch.6d76a4ff8551@nixpkgs.nixlore.dev>
References: <405658@nixpkgs.nixlore.dev> <405658.patch.6d76a4ff8551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405658#discussion_r2082521480
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -34,6 +34,45 @@ $ nix-build doc
> [...]
> +Alternatively, you can load it by first entering the doc folder:
> +
> +```ShellSession
> +$ cd /path/to/nixpkgs/doc
> +$ nix-shell
> +```
> +
> +From there, all utilities provided by the `shell.nix` file will be available in your PATH.

Which `shell.nix` file? The particular one in that directory doesn't even say what it provides because the source of truth lives somewhere else. Not sure the sentence is even needed...

```suggestion
```
