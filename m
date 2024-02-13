From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wandb: 0.16.0 -> 0.16.3
Date: Tue, 13 Feb 2024 22:06:47 +0000
Message-ID: <286848.rc1488644669@nixpkgs.nixlore.dev>
In-Reply-To: <286848.patch.9614a44524d0@nixpkgs.nixlore.dev>
References: <286848@nixpkgs.nixlore.dev> <286848.patch.9614a44524d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286848#discussion_r1488644669
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -64,7 +64,7 @@ buildPythonPackage rec {
>      owner = pname;
>      repo = pname;

```suggestion
    owner = "wandb";
    repo = "wandb";
```
#277994
