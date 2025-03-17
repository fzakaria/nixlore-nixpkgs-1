From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Isobiscuit package
Date: Mon, 17 Mar 2025 18:43:54 +0000
Message-ID: <390678.rc1999408653@nixpkgs.nixlore.dev>
In-Reply-To: <390678.patch.de5bfe562165@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev> <390678.patch.de5bfe562165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678#discussion_r1999408653
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isobiscuit/default.nix b/pkgs/by-name/is/isobiscuit/default.nix
> @@ -0,0 +1,15 @@
> +{
> +  lib,
> +  fetchPypi,
> +  buildPythonPackage,

```suggestion
```
just use `python3Packages.buildPythonPackage`
