From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-language-server: init at 18.2.0
Date: Sat, 28 Sep 2024 22:02:08 +0000
Message-ID: <343326.rc1779806796@nixpkgs.nixlore.dev>
In-Reply-To: <343326.patch.4b576233baae@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev> <343326.patch.4b576233baae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326#discussion_r1779806796
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2965,6 +2965,12 @@
> [...]
>      name = "Boris Babić";
>    };
> +  bornedj = {
> +    email = "borne.danielj@gmail.com";
> +    github = "bornedj";
> +    githubId = 65796927;
> +    name = "Daniel Borne";
> +  };

This must go in a separate commit that comes before the package, but you should keep it in this PR.
