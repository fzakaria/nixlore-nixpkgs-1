From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.simplekv: fix dependencies
Date: Tue, 11 Mar 2025 12:15:25 +0000
Message-ID: <388796.rc1989123273@nixpkgs.nixlore.dev>
In-Reply-To: <388796.rc1988797702@nixpkgs.nixlore.dev>
References: <388796@nixpkgs.nixlore.dev> <388796.rc1988797702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388796#discussion_r1989123273
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplekv/default.nix b/pkgs/development/python-modules/simplekv/default.nix
> @@ -40,11 +45,28 @@ buildPythonPackage rec {
>      "test_concurrent_mkdir"
>    ];

Addressed in mainline thread. Resolving here for the `optional-dependencies.git` vs `dulwich` usage.
