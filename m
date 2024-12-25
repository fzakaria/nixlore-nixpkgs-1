From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ffmpy: 0.4.0 -> 0.5.0
Date: Wed, 25 Dec 2024 18:52:33 +0000
Message-ID: <367775.rc1897450269@nixpkgs.nixlore.dev>
In-Reply-To: <367775.rc1896262533@nixpkgs.nixlore.dev>
References: <367775@nixpkgs.nixlore.dev> <367775.rc1896262533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367775#discussion_r1897450269
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
> @@ -21,12 +21,12 @@ buildPythonPackage rec {
>      owner = "Ch00k";
>      repo = "ffmpy";
>      rev = "refs/tags/${version}";

This is toil. Perhaps i should script a well-tested treewide?
