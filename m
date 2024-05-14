From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 13:45:57 +0000
Message-ID: <311156.rc1600073969@nixpkgs.nixlore.dev>
In-Reply-To: <311156.r2055336866@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.r2055336866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600073969
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capstone/default.nix b/pkgs/development/python-modules/capstone/default.nix
> @@ -11,8 +11,8 @@ buildPythonPackage rec {
>    version = lib.getVersion capstone;
>    format = "setuptools";

```suggestion
  pyproject = true;
```
Also, please add `setuptools` to `build-system`.
