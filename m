From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.cma: 3.3.0 -> 3.4.0
Date: Tue, 06 Aug 2024 18:01:41 +0000
Message-ID: <332598.rc1705924897@nixpkgs.nixlore.dev>
In-Reply-To: <332598.patch.6f309f778c5e@nixpkgs.nixlore.dev>
References: <332598@nixpkgs.nixlore.dev> <332598.patch.6f309f778c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332598#discussion_r1705924897
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cma/default.nix b/pkgs/development/python-modules/cma/default.nix
> @@ -5,23 +5,26 @@
>    numpy,
>    python,
>    pythonOlder,
> +  setuptools

```suggestion
  setuptools,
```
