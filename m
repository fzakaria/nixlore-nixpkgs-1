From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.databases: 0.8.0 -> 0.9.0
Date: Sat, 02 Mar 2024 06:50:10 +0000
Message-ID: <292740.rc1509899514@nixpkgs.nixlore.dev>
In-Reply-To: <292740.patch.7dee15db56d9@nixpkgs.nixlore.dev>
References: <292740@nixpkgs.nixlore.dev> <292740.patch.7dee15db56d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292740#discussion_r1509899514
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databases/default.nix b/pkgs/development/python-modules/databases/default.nix
> @@ -22,7 +22,7 @@ buildPythonPackage rec {
>      owner = "encode";
>      repo = pname;

```suggestion
    repo = "databases";
```
