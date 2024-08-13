From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: modernize python packages
Date: Tue, 13 Aug 2024 15:28:34 +0000
Message-ID: <334019.rc1715506649@nixpkgs.nixlore.dev>
In-Reply-To: <334019.rc1713113541@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev> <334019.rc1713113541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019#discussion_r1715506649
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/podcats/default.nix b/pkgs/development/python-modules/podcats/default.nix
> @@ -20,10 +21,12 @@ buildPythonPackage rec {
>  
>    patchPhase = ''

switched to `postPatch`
