From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 05 Dec 2023 01:38:05 +0000
Message-ID: <270537.rc1414739374@nixpkgs.nixlore.dev>
In-Reply-To: <270537.r1763752440@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.r1763752440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1414739374
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/packages-from-directory/default.nix b/pkgs/test/packages-from-directory/default.nix

Tests for `lib` should be in `lib/tests` (or you can also create `lib/filesystem/tests`, see also https://github.com/NixOS/nixpkgs/tree/master/lib#running-tests)
