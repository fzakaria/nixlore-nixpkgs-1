From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx: add graphviz to the check inputs make checks pass
Date: Sun, 17 Nov 2024 18:30:19 +0000
Message-ID: <356511.rc1845555592@nixpkgs.nixlore.dev>
In-Reply-To: <356511.patch.857ed2065bf3@nixpkgs.nixlore.dev>
References: <356511@nixpkgs.nixlore.dev> <356511.patch.857ed2065bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356511#discussion_r1845555592
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -36,6 +36,7 @@
>    html5lib,
>    pytestCheckHook,
>    pytest-xdist,
> +  graphviz

```suggestion
  graphviz,
```
