From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: fix rendering issue
Date: Tue, 10 Dec 2024 20:16:40 +0000
Message-ID: <363616.rc1878785543@nixpkgs.nixlore.dev>
In-Reply-To: <363616.patch.c6d47da32a84@nixpkgs.nixlore.dev>
References: <363616@nixpkgs.nixlore.dev> <363616.patch.c6d47da32a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363616#discussion_r1878785543
X-GitHub-Login: fgaz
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
> +    (fetchpatch {
> +      url = "https://github.com/organicmaps/organicmaps/commit/6a2e3e9f9f8a745cc2759a8ac8e429f7bcd648b6.patch";

> This commit does not belong to any branch on this repository, and may belong to a fork outside of the repository.

Use the merged commit, https://github.com/organicmaps/organicmaps/commit/1caf64e315c988cd8d5196c80be96efec6c74ccc
