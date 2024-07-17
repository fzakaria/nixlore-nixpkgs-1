From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: use buildPythonApplication, default to withLdap = false
Date: Wed, 17 Jul 2024 08:22:40 +0000
Message-ID: <326398.rc1680640773@nixpkgs.nixlore.dev>
In-Reply-To: <326398.patch.c437fb23e125@nixpkgs.nixlore.dev>
References: <326398@nixpkgs.nixlore.dev> <326398.patch.c437fb23e125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326398#discussion_r1680640773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -158,6 +158,7 @@ mapAliases ({
>    email_validator = email-validator; # added 2022-06-22
>    enhancements = throw "enhancements is unmaintained upstream and has therefore been removed"; # added 2023-10-27
>    et_xmlfile = et-xmlfile; # added 2023-10-16
> +  etebase-server = throw "pkgs.python3.etebase-server has been removed, use pkgs.etebase-server"; # added 2024-07-16

```suggestion
  etebase-server = pkgs.etebase-server; # added 2024-07-16
```
that should also just work
