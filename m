From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python312Packages.python-apt: 2.7.6 -> 2.8.0
Date: Wed, 24 Jul 2024 14:58:44 +0000
Message-ID: <329667.c2248238274@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667#issuecomment-2248238274
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I can make `charmcraft` work properly with the following diff, which could be included here too?

```diff
diff --git a/pkgs/by-name/ch/charmcraft/package.nix b/pkgs/by-name/ch/charmcraft/package.nix
index a2ea187240c8..c2211f5a7e5e 100644
--- a/pkgs/by-name/ch/charmcraft/package.nix
+++ b/pkgs/by-name/ch/charmcraft/package.nix
@@ -42,6 +42,7 @@ python3Packages.buildPythonApplication rec {
     requests
     requests-toolbelt
     requests-unixsocket
+    setuptools
     snap-helpers
     tabulate
     urllib3
```
