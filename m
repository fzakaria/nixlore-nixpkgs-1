From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sat, 30 Dec 2023 10:24:33 +0000
Message-ID: <277661.c1872499924@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#issuecomment-1872499924
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference the arch build script for how to bundle:
https://github.com/hhd-dev/hhd/blob/master/PKGBUILD

I would suggest referencing how nix packages pypi and bundling from that instead of the git. 

It will be easier to maintain and, since pypi is immutable, it is also more secure.

Fedora bazzite bundles from pypi too.
