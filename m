From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-authentication-azure: 1.9.3 -> 1.9.5
Date: Tue, 12 Aug 2025 21:14:55 +0000
Message-ID: <421632.rc2271267269@nixpkgs.nixlore.dev>
In-Reply-To: <421632.patch.c503cdb2ae52@nixpkgs.nixlore.dev>
References: <421632@nixpkgs.nixlore.dev> <421632.patch.c503cdb2ae52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421632#discussion_r2271267269
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/microsoft-kiota-authentication-azure/default.nix b/pkgs/development/python-modules/microsoft-kiota-authentication-azure/default.nix
> @@ -25,7 +25,7 @@ buildPythonPackage rec {
>      owner = "microsoft";
>      repo = "kiota-python";
>      tag = "microsoft-kiota-serialization-text-v${version}";

```suggestion
    tag = "microsoft-kiota-authentication-azure-v${version}";
```
