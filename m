From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 27 Jun 2024 08:05:09 +0000
Message-ID: <320189.rc1656663062@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1656583972@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1656583972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1656663062
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmt-core/package.nix b/pkgs/by-name/dm/dmt-core/package.nix
> @@ -0,0 +1,71 @@
> +{ lib, buildPythonApplication, fetchurl, fetchPypi, pythonPackages }:

> Why was this switched to `pythonPackages`? That's going to be python 2.x, which is wrong.

It's in the PR. I was told too but I now know it's python 2.x so definitely won't be doing that.
