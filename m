From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.emoji: 2.12.1 -> 2.13.0
Date: Fri, 20 Sep 2024 04:55:35 +0000
Message-ID: <343172.rc1767981738@nixpkgs.nixlore.dev>
In-Reply-To: <343172.patch.d52a7b2b5a49@nixpkgs.nixlore.dev>
References: <343172@nixpkgs.nixlore.dev> <343172.patch.d52a7b2b5a49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343172#discussion_r1767981738
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emoji/default.nix b/pkgs/development/python-modules/emoji/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>      owner = "carpedm20";
>      repo = pname;

```suggestion
    repo = "emoji";
```
#277994
