From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.gpy: 1.13.1 -> 1.13.2
Date: Mon, 09 Sep 2024 22:51:48 +0000
Message-ID: <340866.rc1751029014@nixpkgs.nixlore.dev>
In-Reply-To: <340866.patch.f4286f85a0c5@nixpkgs.nixlore.dev>
References: <340866@nixpkgs.nixlore.dev> <340866.patch.f4286f85a0c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340866#discussion_r1751029014
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpy/default.nix b/pkgs/development/python-modules/gpy/default.nix
> @@ -55,6 +64,5 @@ buildPythonPackage rec {
>      changelog = "https://github.com/SheffieldML/GPy/releases/tag/v.${version}";

the path for the release logs has changed (it's now `.../v${version}` instead of `.../v.${version}`
