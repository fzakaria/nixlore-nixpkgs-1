From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.robotframework-seleniumlibrary: 6.7.0 -> 6.7.1
Date: Wed, 26 Mar 2025 23:34:46 +0000
Message-ID: <389029.rc2015131969@nixpkgs.nixlore.dev>
In-Reply-To: <389029.patch.509f3d08e20d@nixpkgs.nixlore.dev>
References: <389029@nixpkgs.nixlore.dev> <389029.patch.509f3d08e20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389029#discussion_r2015131969
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
> @@ -15,15 +15,15 @@
> [...]
>  
>    # no tests included in PyPI tarball
>    src = fetchFromGitHub {
>      owner = "robotframework";
>      repo = "SeleniumLibrary";
>      tag = "v${version}";
> -    sha256 = "sha256-fiuqJLisCvsVrQfxTDC0koTK7BqkG2x7lnPkvBTZY9E=";
> +    sha256 = "sha256-pKAOVycckUCe93wMk9kql1lY6WeUTiS4lk/skDAfKCY=";

```suggestion
    hash = "sha256-pKAOVycckUCe93wMk9kql1lY6WeUTiS4lk/skDAfKCY=";
```
