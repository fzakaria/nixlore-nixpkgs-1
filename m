From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Netgen: init at 6.2.2405
Date: Fri, 15 Nov 2024 14:20:36 +0000
Message-ID: <355445.rc1843903090@nixpkgs.nixlore.dev>
In-Reply-To: <355445.patch.f77d0dbe8041@nixpkgs.nixlore.dev>
References: <355445@nixpkgs.nixlore.dev> <355445.patch.f77d0dbe8041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355445#discussion_r1843903090
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen/find-git-not-mendatory.patch b/pkgs/by-name/ne/netgen/find-git-not-mendatory.patch
> @@ -0,0 +1,13 @@
> +diff --git a/cmake/generate_version_file.cmake b/cmake/generate_version_file.cmake
> +index 780c287b..e84461cc 100644
> +--- a/cmake/generate_version_file.cmake
> ++++ b/cmake/generate_version_file.cmake
> +@@ -5,7 +5,7 @@ endif()
> + if(NETGEN_VERSION_GIT)

Can't we simply set `NETGEN_VERSION_GIT` in cmake flags?
