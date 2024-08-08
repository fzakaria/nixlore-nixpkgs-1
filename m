From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.container-inspector: 33.0.0 -> 33.0.1
Date: Thu, 08 Aug 2024 16:14:18 +0000
Message-ID: <333244.rc1709855509@nixpkgs.nixlore.dev>
In-Reply-To: <333244.patch.380c8262a27d@nixpkgs.nixlore.dev>
References: <333244@nixpkgs.nixlore.dev> <333244.patch.380c8262a27d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333244#discussion_r1709855509
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/container-inspector/default.nix b/pkgs/development/python-modules/container-inspector/default.nix
> @@ -22,7 +22,7 @@ buildPythonPackage rec {
>      owner = "nexB";
>      repo = pname;

```suggestion
    repo = "container-inspector";
```
