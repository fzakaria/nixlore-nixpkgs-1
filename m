From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.orbax-checkpoint: 0.5.5 -> 0.5.7
Date: Tue, 02 Apr 2024 22:33:21 +0000
Message-ID: <300913.rc1548700660@nixpkgs.nixlore.dev>
In-Reply-To: <300913.patch.766f3e85e1f4@nixpkgs.nixlore.dev>
References: <300913@nixpkgs.nixlore.dev> <300913.patch.766f3e85e1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300913#discussion_r1548700660
X-GitHub-Login: samuela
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

are these new? i've never seen them before -- are there docs to checkout for them?

if they aren't necessary for the upgrade, i propose that we leave the diff to a separate PR
