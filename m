From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add stasbadzi
Date: Tue, 06 May 2025 14:03:52 +0000
Message-ID: <404632.rc2075556019@nixpkgs.nixlore.dev>
In-Reply-To: <404632.patch.58fe77405f4e@nixpkgs.nixlore.dev>
References: <404632@nixpkgs.nixlore.dev> <404632.patch.58fe77405f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404632#discussion_r2075556019
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23281,6 +23281,12 @@
> [...]
>      name = "Starzation";
>    };
> +  stasbadzi {
> +    name = "Stanisław Badziak"
> +    email = "stasbadzi@gmail.com"
> +    github = "stas-badzi"
> +    githubId = 151390437
> +  };

```suggestion
  stasbadzi = {
    name = "Stanisław Badziak";
    email = "stasbadzi@gmail.com";
    github = "stas-badzi";
    githubId = 151390437;
  };
```
