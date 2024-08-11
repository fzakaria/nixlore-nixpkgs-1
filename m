From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/licenses: remove incorrect comment about mit and x11
Date: Sun, 11 Aug 2024 14:07:25 +0000
Message-ID: <333915.patch.fddb874f91c2@nixpkgs.nixlore.dev>
In-Reply-To: <333915@nixpkgs.nixlore.dev>
References: <333915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333915/commits/fddb874f91c21833f0e76fa9fbc43beaf8bcb733
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spdx has a diffrent id for both and so do we!
---
 lib/licenses.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index c79617be2166..6be2bc654ae2 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -862,8 +862,6 @@ lib.mapAttrs mkLicense ({
     url = "https://opensource.org/licenses/MirOS";
   };
 
-  # spdx.org does not (yet) differentiate between the X11 and Expat versions
-  # for details see https://en.wikipedia.org/wiki/MIT_License#Various_versions
   mit = {
     spdxId = "MIT";
     fullName = "MIT License";
