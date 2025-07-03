From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Thu, 03 Jul 2025 19:42:38 +0000
Message-ID: <420566.rc2183633092@nixpkgs.nixlore.dev>
In-Reply-To: <420566.patch.444b7f316f86@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev> <420566.patch.444b7f316f86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#discussion_r2183633092
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -723,6 +723,12 @@
> [...]
>      name = "Eugene";
>    };
> +  afermg = {
> +    email = "afer.mg@gmail.com";
> +    github = "afermg";
> +    githubId = 14353896;
> +    name = "Alan Munoz";
> +  };

This needs to be a separate commit with the title `maintainers: add afermg`.

See the contribution guidelines:
- https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
- https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer

The second commit should then be `python3Packages.pynng: init at 0-unstable-2025-05-27`. There should be no further commits in the PR. You can achieve this by rebasing and squashing, see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests, step 7.
