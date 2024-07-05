From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silice: unstable-2022-08-05 -> 0-unstable-2024-06-23, adopt
Date: Fri, 05 Jul 2024 22:19:27 +0000
Message-ID: <324608.rc1667188034@nixpkgs.nixlore.dev>
In-Reply-To: <324608.rc1666531430@nixpkgs.nixlore.dev>
References: <324608@nixpkgs.nixlore.dev> <324608.rc1666531430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324608#discussion_r1667188034
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/silice/default.nix b/pkgs/development/compilers/silice/default.nix
> @@ -78,10 +95,16 @@ stdenv.mkDerivation rec {
>        pipeline_sort = testProject "pipeline_sort";
>      };
>  
> -  meta = with lib; {
> +  passthru.updateScript = unstableGitUpdater { };

No.
