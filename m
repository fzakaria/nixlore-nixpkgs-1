From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 07:54:59 +0000
Message-ID: <421104.rc2176722571@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2176310089@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2176310089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2176722571
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -313,61 +313,52 @@ If the related change is essential for the contribution at hand, make clear why
> [...]
> -To streamline automated updates, leverage the nixpkgs-merge-bot by simply commenting `@NixOS/nixpkgs-merge-bot merge`.
> -The bot will verify if the following conditions are met, refusing to merge otherwise:
> +You can use the nixpkgs-merge-bot by commenting `@NixOS/nixpkgs-merge-bot merge`.
> +The bot will verify the following conditions, refusing to merge otherwise:
>  
>  - the PR author should be @r-ryantm or a Nixpkgs committer;
> -- the commenter that issued the command should be among the package maintainers;
> +- the commenter should be among the package maintainers;

Yeah, that's better. I did:

```
You can invoke the nixpkgs-merge-bot by commenting `@NixOS/nixpkgs-merge-bot merge`.
[...]
- the invoker should be among the package maintainers;
```
