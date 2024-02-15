From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymc: 5.10.3 -> 5.10.4
Date: Thu, 15 Feb 2024 12:09:26 +0000
Message-ID: <288766.rc1490915408@nixpkgs.nixlore.dev>
In-Reply-To: <288766.rc1489799336@nixpkgs.nixlore.dev>
References: <288766@nixpkgs.nixlore.dev> <288766.rc1489799336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288766#discussion_r1490915408
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix

Ok, in fact the package does build fine.
The issue is that `pymc.passthru.tests` is not a thing so of course if fails to build.
