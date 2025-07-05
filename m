From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.std2: unstable-2023-10-07 -> 0.1.10-unstable-2025-01-20
Date: Sat, 05 Jul 2025 10:00:17 +0000
Message-ID: <377881.rc2187043791@nixpkgs.nixlore.dev>
In-Reply-To: <377881.patch.af393325d578@nixpkgs.nixlore.dev>
References: <377881@nixpkgs.nixlore.dev> <377881.patch.af393325d578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377881#discussion_r2187043791
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/std2/default.nix b/pkgs/development/python-modules/std2/default.nix
> @@ -7,14 +7,14 @@
>  
>  buildPythonPackage {
>    pname = "std2";
> -  version = "unstable-2023-10-07";
> +  version = "0.1.10";

This is still unstable, because it's not on a tag or anything - it's on a commit of the main branch.

```suggestion
  version = "0.1.10-unstable-2025-01-20";
```
