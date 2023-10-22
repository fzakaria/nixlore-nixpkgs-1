From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kivy: fix build on Darwin
Date: Sun, 22 Oct 2023 23:49:09 +0000
Message-ID: <262816.rc1367993212@nixpkgs.nixlore.dev>
In-Reply-To: <262816.patch.d466a3471d21@nixpkgs.nixlore.dev>
References: <262816@nixpkgs.nixlore.dev> <262816.patch.d466a3471d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262816#discussion_r1367993212
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -20,6 +20,14 @@ buildPythonPackage rec {
>      hash = "sha256-k9LIiLtlHY6H1xfVylI/Xbm7R6pCpC5UHe8GWnCwEGA=";
>    };
>  
> +  patches = [
> +    # Fixes incompatible function pointer conversion errors with clang 16.

```suggestion
    # Fixes incompatible function pointer conversion errors with clang 16.
    # https://github.com/kivy/kivy/pull/8415
```
