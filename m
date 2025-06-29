From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 29 Jun 2025 12:28:25 +0000
Message-ID: <418925.rc2173742044@nixpkgs.nixlore.dev>
In-Reply-To: <418925.rc2173524968@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.rc2173524968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2173742044
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix

It appears that the general replacement for those are `python3Packages.buildPythonPackage` and `python3Packages.cython` (there are many more python packages outside `by-name/py`), but yeah, maybe let's just keep it as-is for now.
