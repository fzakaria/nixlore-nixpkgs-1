From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.orbax-checkpoint: 0.5.5 -> 0.5.7
Date: Tue, 02 Apr 2024 22:48:23 +0000
Message-ID: <300913.rc1548714731@nixpkgs.nixlore.dev>
In-Reply-To: <300913.rc1548700660@nixpkgs.nixlore.dev>
References: <300913@nixpkgs.nixlore.dev> <300913.rc1548700660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300913#discussion_r1548714731
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -1,43 +1,43 @@
> [...]
>  
> -  nativeBuildInputs = [
> +  build-system = [
>      flit-core
>    ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [

Yes, they are new (from ~2 months ago).

https://github.com/NixOS/nixpkgs/commit/4d0cca465476a1142c187198c9fe3fcd89aec6d1
https://github.com/NixOS/nixpkgs/commit/b9138b7c072f55dcfd7b8c0747c3c4291bd0b28e

However, I removed them from this PR to not clutter the git blame.
