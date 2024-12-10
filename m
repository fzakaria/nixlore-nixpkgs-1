From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: fix rendering issue
Date: Tue, 10 Dec 2024 14:59:32 +0000
Message-ID: <363616.rc1878263768@nixpkgs.nixlore.dev>
In-Reply-To: <363616.patch.c6d47da32a84@nixpkgs.nixlore.dev>
References: <363616@nixpkgs.nixlore.dev> <363616.patch.c6d47da32a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363616#discussion_r1878263768
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
> @@ -40,6 +41,14 @@ in stdenv.mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # Fix for https://github.com/organicmaps/organicmaps/issues/7838

Fetch patch from in-tree commit, or vendor patch since it may be messy to fetch them. https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches
