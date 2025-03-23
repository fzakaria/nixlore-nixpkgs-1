From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosonos: init at 0.1.9
Date: Sun, 23 Mar 2025 23:16:52 +0000
Message-ID: <392060.rc2009289076@nixpkgs.nixlore.dev>
In-Reply-To: <392060.patch.bda104f29a9e@nixpkgs.nixlore.dev>
References: <392060@nixpkgs.nixlore.dev> <392060.patch.bda104f29a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392060#discussion_r2009289076
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix

`pythonPackage` referes to the legacy `python2` package set.

Use `python3Packages.aiosonos` instead in the commit message.
