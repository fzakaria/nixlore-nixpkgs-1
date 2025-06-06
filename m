From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdoc: 15.0.3 -> 15.0.4
Date: Fri, 06 Jun 2025 21:12:09 +0000
Message-ID: <414572.rc2132914612@nixpkgs.nixlore.dev>
In-Reply-To: <414572.patch.edbdd9612234@nixpkgs.nixlore.dev>
References: <414572@nixpkgs.nixlore.dev> <414572.patch.edbdd9612234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414572#discussion_r2132914612
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc/default.nix b/pkgs/development/python-modules/pdoc/default.nix
> @@ -24,7 +24,7 @@ buildPythonPackage rec {
>      owner = "mitmproxy";
>      repo = "pdoc";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
