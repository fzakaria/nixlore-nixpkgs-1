From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add instructions to load development utilities
Date: Fri, 09 May 2025 21:20:36 +0000
Message-ID: <405658.rc2082515192@nixpkgs.nixlore.dev>
In-Reply-To: <405658.patch.6d76a4ff8551@nixpkgs.nixlore.dev>
References: <405658@nixpkgs.nixlore.dev> <405658.patch.6d76a4ff8551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405658#discussion_r2082515192
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -34,6 +34,45 @@ $ nix-build doc
> [...]
> +
> +```
> +/**/.envrc
> +/**/.direnv
> +```
> +
> +Now, everytime you enter the `/path/to/nixpkgs/doc`, the shell will be loaded for you automatically.
> +

We already have the [direnv guide](https://nix.dev/guides/recipes/direnv) for that, so maybe we can collapse this to a link?

````suggestion
To load the shell utilities automatically when entering that directory, [set up `nix-direnv`](https://nix.dev/guides/recipes/direnv).
Make sure that your local files aren't added to Git history by adding the following lines to `.git/info/exclude` at the root of the Nixpkgs repository:

```
/**/.envrc
/**/.direnv
```
````
