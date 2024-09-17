From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.annexremote: 1.6.5 -> 1.6.6
Date: Tue, 17 Sep 2024 19:12:05 +0000
Message-ID: <342387.rc1763767918@nixpkgs.nixlore.dev>
In-Reply-To: <342387.patch.f0591af948ba@nixpkgs.nixlore.dev>
References: <342387@nixpkgs.nixlore.dev> <342387.patch.f0591af948ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342387#discussion_r1763767918
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/annexremote/default.nix b/pkgs/development/python-modules/annexremote/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>      owner = "Lykos153";
>      repo = "AnnexRemote";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-8WAa5EO5n/dccNW0TUwFgcRjvDFt8QfpHIX2arM4HGc=";
> +    hash = "sha256-RShDcqAjG+ujGzWu5S9za24WSsIWctqi3nWQ8EU4DTo=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
