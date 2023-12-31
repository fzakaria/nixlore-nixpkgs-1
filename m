From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linenoise: 1.0.10 -> 1.0-34-g93b2db9
Date: Sun, 31 Dec 2023 19:59:06 +0000
Message-ID: <276618.rc1438924478@nixpkgs.nixlore.dev>
In-Reply-To: <276618.patch.75afd4c0beae@nixpkgs.nixlore.dev>
References: <276618@nixpkgs.nixlore.dev> <276618.patch.75afd4c0beae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276618#discussion_r1438924478
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13699,6 +13699,12 @@
> [...]
>      name = "rembo10";
>    };
> +  remexre = {
> +    email = "nathan+nixpkgs@remexre.com";
> +    github = "remexre";
> +    githubId = 4196789;
> +    name = "Nathan Ringo";
> +  };

```suggestion
  remexre = {
    email = "nathan+nixpkgs@remexre.com";
    github = "remexre";
    githubId = 4196789;
    name = "Nathan Ringo";
  };
```
please split this out into it's own commit called: `maintainers add remexre`
