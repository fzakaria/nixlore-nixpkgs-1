From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: 6.58 -> 7.21.01
Date: Thu, 06 Feb 2025 09:27:35 +0000
Message-ID: <369799.rc1944388713@nixpkgs.nixlore.dev>
In-Reply-To: <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
References: <369799@nixpkgs.nixlore.dev> <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369799#discussion_r1944388713
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
> @@ -1,21 +1,26 @@
> [...]
> -  format = "other";
> +  version = "7.03.04";
> +  format = "setuptools";
>  
>    src = fetchFromGitHub {
>      owner = "GAM-team";
>      repo = "GAM";
>      rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
This is a new optional argument for `fetchFromGitHub`, see cb9f9a1e5a51a87d59b373db7016cee1608debd5.
