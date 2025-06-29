From: "Stefan Wiehler" <me@sephalon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/kodi: remove sephalon
Date: Sun, 29 Jun 2025 06:34:02 +0000
Message-ID: <420931.patch.c82b750dd415@nixpkgs.nixlore.dev>
In-Reply-To: <420931@nixpkgs.nixlore.dev>
References: <420931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420931/commits/c82b750dd41543c06e224bf726fb768eee38f4bc
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up only contributing once for the Kodi 18 update and
InputStream Adaptive addon packaging.
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d2c113d2402a..2cf64879652b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -693,7 +693,6 @@ with lib.maintainers;
       kazenyuk
       minijackson
       peterhoeg
-      sephalon
     ];
     scope = "Maintain Kodi and related packages.";
     shortName = "Kodi";
