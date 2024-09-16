From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysimplegui: remove
Date: Mon, 16 Sep 2024 16:48:19 +0000
Message-ID: <342332.rc1761496565@nixpkgs.nixlore.dev>
In-Reply-To: <342332.patch.991b21f9df4c@nixpkgs.nixlore.dev>
References: <342332@nixpkgs.nixlore.dev> <342332.patch.991b21f9df4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342332#discussion_r1761496565
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -468,6 +468,7 @@ mapAliases ({
>    pyruckus = throw "pyruckus has been removed, it was deprecrated in favor of aioruckus."; # added 2023-09-07
>    py_scrypt = py-scrypt; # added 2024-01-07
>    pysha3 = throw "pysha3 has been removed, use safe-pysha3 instead"; # added 2023-05-20
> +  pysimplegui = throw "update to v5 broke the package, it now needs rsa and is trying to access an X11 socket";

```suggestion
  pysimplegui = throw "pysimplegui update to v5 broke the package, it now needs a license key to decrypt the source code";
```
