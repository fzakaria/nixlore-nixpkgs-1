From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add instructions to load development utilities
Date: Fri, 09 May 2025 21:10:24 +0000
Message-ID: <405658.rc2082502552@nixpkgs.nixlore.dev>
In-Reply-To: <405658.patch.6d76a4ff8551@nixpkgs.nixlore.dev>
References: <405658@nixpkgs.nixlore.dev> <405658.patch.6d76a4ff8551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405658#discussion_r2082502552
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -34,6 +34,45 @@ $ nix-build doc
> [...]
> +```
> +
> +Alternatively, you can load it by first entering the doc folder:
> +
> +```ShellSession
> +$ cd /path/to/nixpkgs/doc
> +$ nix-shell
> +```

````suggestion
Load it from the Nixpkgs documentation directory with:

```ShellSession
$ cd /path/to/nixpkgs/doc
$ nix-shell
```
````

Let's not provide multiple (almost?) equivalent options, it's complicated enough as it is. If there's any reason to prefer to start at the repo root, use that of course. I picked the doc dir because with the direnv setup you simply skip the second command.
