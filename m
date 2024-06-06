From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-arango: 7.9.1 -> 8.0.0
Date: Thu, 06 Jun 2024 17:25:10 +0000
Message-ID: <317645.rc1629949388@nixpkgs.nixlore.dev>
In-Reply-To: <317645.patch.ec5da3b969ce@nixpkgs.nixlore.dev>
References: <317645@nixpkgs.nixlore.dev> <317645.patch.ec5da3b969ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317645#discussion_r1629949388
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-arango/default.nix b/pkgs/development/python-modules/python-arango/default.nix
> @@ -42,7 +42,7 @@ buildPythonPackage rec {
>      owner = "ArangoDB-Community";

```suggestion
    owner = "arangodb";
```
