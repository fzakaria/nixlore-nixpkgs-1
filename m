From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Tue, 16 Jul 2024 05:45:39 +0000
Message-ID: <323696.rc1678790477@nixpkgs.nixlore.dev>
In-Reply-To: <323696.patch.7ac2ec59781a@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.patch.7ac2ec59781a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1678790477
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15815,6 +15815,11 @@
>      githubId = 358550;
>      name = "Philip Lykke Carlsen";
>    };
> +  plebhash = {
> +    email = "plebhash@proton.me";
> +    github = "plebhash";
> +    githubId = 147345153;
> +  };

`name` must be defined. It's fine to just put your nym there like this.

```suggestion
  plebhash = {
    name = "plebhash";
    email = "plebhash@proton.me";
    github = "plebhash";
    githubId = 147345153;
  };
```
