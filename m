From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 10:45:07 +0000
Message-ID: <373563.rc1914611344@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.63b42ea0e745@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.63b42ea0e745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914611344
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
> @@ -2,33 +2,40 @@
>    lib,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  pythonOlder,

```suggestion
```
This is not needed anymore right ?
