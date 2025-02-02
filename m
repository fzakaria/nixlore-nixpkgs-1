From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.milc: 1.8.0 -> 1.9.1
Date: Sun, 02 Feb 2025 19:31:05 +0000
Message-ID: <375387.rc1938561106@nixpkgs.nixlore.dev>
In-Reply-To: <375387.patch.d23f8d2582c4@nixpkgs.nixlore.dev>
References: <375387@nixpkgs.nixlore.dev> <375387.patch.d23f8d2582c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375387#discussion_r1938561106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/milc/default.nix b/pkgs/development/python-modules/milc/default.nix
> @@ -2,42 +2,71 @@
> [...]
> -  format = "setuptools";
> +  version = "1.9.1";
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "clueboard";
>      repo = "milc";
>      rev = version;

```suggestion
    tag = version;
```
