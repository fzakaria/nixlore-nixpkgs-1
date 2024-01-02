From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/licenses: remove sudo license
Date: Tue, 02 Jan 2024 21:43:17 +0000
Message-ID: <278356.patch.7f78d098c361@nixpkgs.nixlore.dev>
In-Reply-To: <278356@nixpkgs.nixlore.dev>
References: <278356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278356/commits/7f78d098c361c2030e7148a784f979da31f7a79f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its the ISC license and not just the ISC-like
---
 lib/licenses.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 8dc01e560746..837bbf3ddc90 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1073,12 +1073,6 @@ in mkLicense lset) ({
     url = "https://github.com/thestk/stk/blob/master/LICENSE";
   };
 
-  sudo = {
-    shortName = "sudo";
-    fullName = "Sudo License (ISC-style)";
-    url = "https://www.sudo.ws/about/license/";
-  };
-
   sustainableUse = {
     shortName = "sustainable";
     fullName = "Sustainable Use License";
