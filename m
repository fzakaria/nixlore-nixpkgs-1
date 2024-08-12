From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: modernize python packages
Date: Mon, 12 Aug 2024 02:04:39 +0000
Message-ID: <334019.rc1713113541@nixpkgs.nixlore.dev>
In-Reply-To: <334019.patch.4fe439e48c4b@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev> <334019.patch.4fe439e48c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019#discussion_r1713113541
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/podcats/default.nix b/pkgs/development/python-modules/podcats/default.nix
> @@ -20,10 +21,12 @@ buildPythonPackage rec {
>  
>    patchPhase = ''

this one's missing the pre-/post-phase hooks, I know it steps outside of the PR scope but it would affect the build
