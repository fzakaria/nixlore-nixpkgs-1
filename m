From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adds missing argument to setPrio
Date: Wed, 22 May 2024 07:26:29 +0000
Message-ID: <313589.patch.f6a6d80cd2b4@nixpkgs.nixlore.dev>
In-Reply-To: <313589@nixpkgs.nixlore.dev>
References: <313589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313589/commits/f6a6d80cd2b4107caed6360cec18dfb5e3946e5a
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 1bed34779b5d..8fa93d40d595 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -134,12 +134,13 @@ rec {
   /**
     Set the nix-env priority of the package.
 
-
     # Inputs
 
     `priority`
-
     : 1\. Function argument
+
+    `drv`
+    : 2\. Function argument
   */
   setPrio = priority: addMetaAttrs { inherit priority; };
 
