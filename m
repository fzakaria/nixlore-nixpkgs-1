From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Thu, 06 Feb 2025 09:31:47 +0000
Message-ID: <348184.rc1944394931@nixpkgs.nixlore.dev>
In-Reply-To: <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev> <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#discussion_r1944394931
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -24823,6 +24823,11 @@
>      githubId = 24979302;
>      name = "Vladimír Zahradník";
>    };
> +  wgrav = {
> +    name = "wgrav";
> +    github = "wgrav01";
> +    githubId = 63617338;
> +    email = "wgrav01@protonmail.com";

```suggestion
    email = "wgrav01@protonmail.com";
  };
```
Needs to be sorted alphabetically.
