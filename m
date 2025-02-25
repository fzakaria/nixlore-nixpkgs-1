From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kikit: 1.7.0 -> 1.7.1, use newer `pyproject = true`
Date: Tue, 25 Feb 2025 14:54:09 +0000
Message-ID: <385032.rc1969949017@nixpkgs.nixlore.dev>
In-Reply-To: <385032.rc1969937769@nixpkgs.nixlore.dev>
References: <385032@nixpkgs.nixlore.dev> <385032.rc1969937769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385032#discussion_r1969949017
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
> @@ -25,16 +25,16 @@ let
> [...]
>      owner = "yaqwsx";
>      repo = "KiKit";
>      tag = "v${version}";
> -    hash = "sha256-b4I+RvxjCAcHam/uhvUQZrnET9QWeBlhobLeXkMcdRA=";
> +    hash = "sha256-GG0OXPoTy219QefQ7GwMen4u66lPob5DI8lU9sqwaRQ=";
>    };
>  
>    propagatedBuildInputs = [

Switched `propagatedBuildInputs` -> `dependencies`.

> also we probably need to add build-system

Done. It's disappointing that the package builds even if I forget to specify that :(
