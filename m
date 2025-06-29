From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 29 Jun 2025 10:06:52 +0000
Message-ID: <418925.rc2173697708@nixpkgs.nixlore.dev>
In-Reply-To: <418925.rc2173524968@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.rc2173524968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2173697708
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix

It is possible but would require changing the arguments quite significantly (in `pkgs/by-name/` we don't get any of `buildPythonPackage` or `cython` in the default scope). We could get around it with `python3.pkgs` but with how few things are in `pkgs/by-name/py/` it seems like packaging python apps there isn't standard (yet).
