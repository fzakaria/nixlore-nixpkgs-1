From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.doctest-ignore-unicode: drop
Date: Mon, 20 May 2024 16:49:06 +0000
Message-ID: <313169.rc1607014983@nixpkgs.nixlore.dev>
In-Reply-To: <313169.patch.a9fd32bcf360@nixpkgs.nixlore.dev>
References: <313169@nixpkgs.nixlore.dev> <313169.patch.a9fd32bcf360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313169#discussion_r1607014983
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -138,6 +138,7 @@ mapAliases ({
>    django_treebeard = django-treebeard; # added 2023-07-25
>    dns = dnspython; # added 2017-12-10
>    docker_pycreds = docker-pycreds; # added 2024-01-03
> +  doctest = throw "doctest-ignore-unicode has been removed since it has been unmaintained for 11 years"; # added 2024-05-20

```suggestion
  doctest-ignore-unicode = throw "doctest-ignore-unicode has been removed since it has been unmaintained for 11 years"; # added 2024-05-20
```
