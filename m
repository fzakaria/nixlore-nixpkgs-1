From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quvi: drop
Date: Sat, 25 Nov 2023 19:43:05 +0000
Message-ID: <269966.rc1405212565@nixpkgs.nixlore.dev>
In-Reply-To: <269966.patch.5a6004785085@nixpkgs.nixlore.dev>
References: <269966@nixpkgs.nixlore.dev> <269966.patch.5a6004785085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269966#discussion_r1405212565
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I think you should also remove the following quvi packages:

```diff
-  quvi = callPackage ../applications/video/quvi/tool.nix {
-    lua5_sockets = lua51Packages.luasocket;
-    lua5 = lua5_1;
-  };
-
-  quvi_scripts = callPackage ../applications/video/quvi/scripts.nix { };
