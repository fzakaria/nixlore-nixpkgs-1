From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Sun, 13 Oct 2024 22:20:58 +0000
Message-ID: <348184.rc1798603481@nixpkgs.nixlore.dev>
In-Reply-To: <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev> <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#discussion_r1798603481
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22872,6 +22872,12 @@
> [...]
>      name = "Vladimír Zahradník";
>    };
> +  wgrav = {
> +    name = "wgrav";
> +    github = "wgrav01";
> +    githubId = 63617338;
> +    email = "wgrav01@protonmail.com";
> +  };

This should be in  it's own comit named `maintainers: add wgrav`
