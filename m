From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.bugzilla: misc refactoring
Date: Wed, 16 Oct 2024 23:48:46 +0000
Message-ID: <349141.rc1803919572@nixpkgs.nixlore.dev>
In-Reply-To: <349141.patch.2dc3caa083b7@nixpkgs.nixlore.dev>
References: <349141@nixpkgs.nixlore.dev> <349141.patch.2dc3caa083b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349141#discussion_r1803919572
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bugzilla/default.nix b/pkgs/development/python-modules/bugzilla/default.nix
> @@ -3,26 +3,28 @@
> [...]
>    requests,
> +  responses,
>    pytestCheckHook,
>    glibcLocalesUtf8,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "bugzilla";

```suggestion
  pname = "python-bugzilla";
```
