From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Fri, 24 Jan 2025 10:32:18 +0000
Message-ID: <374977.rc1928474942@nixpkgs.nixlore.dev>
In-Reply-To: <374977.rc1928463884@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev> <374977.rc1928463884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#discussion_r1928474942
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -45,7 +45,7 @@ buildPythonPackage rec {

Seem that it is already done in python-updates branch.
