From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mud: init at 1.0.1
Date: Mon, 28 Oct 2024 17:59:00 +0000
Message-ID: <350895.rc1819511315@nixpkgs.nixlore.dev>
In-Reply-To: <350895.r2399816093@nixpkgs.nixlore.dev>
References: <350895@nixpkgs.nixlore.dev> <350895.r2399816093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350895#discussion_r1819511315
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mudgit/package.nix b/pkgs/by-name/mu/mudgit/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  fetchPypi,
> +  python3,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
