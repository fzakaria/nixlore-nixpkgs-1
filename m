From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] licenses: mark faircode licenses as faircode
Date: Fri, 03 Jan 2025 18:06:19 +0000
Message-ID: <370685.patch.e4fecc318b37@nixpkgs.nixlore.dev>
In-Reply-To: <370685@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685/commits/e4fecc318b37c61951901d76b46be2c78943b47d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 1e81e5717571..44eca35b919b 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -258,6 +258,7 @@ lib.mapAttrs mkLicense ({
     fullName = "Business Source License 1.1";
     free = false;
     redistributable = true;
+    faircode = true;
   };
 
   caossl = {
@@ -441,6 +442,7 @@ lib.mapAttrs mkLicense ({
     fullName = "Commons Clause License";
     url = "https://commonsclause.com/";
     free = false;
+    faircode = true;
   };
 
   cpl10 = {
@@ -494,6 +496,7 @@ lib.mapAttrs mkLicense ({
     spdxId = "Elastic-2.0";
     fullName = "Elastic License 2.0";
     free = false;
+    faircode = true;
   };
 
   epl10 = {
@@ -1187,6 +1190,7 @@ lib.mapAttrs mkLicense ({
     fullName = "Server Side Public License";
     url = "https://www.mongodb.com/licensing/server-side-public-license";
     free = false;
+    faircode = true;
     # NOTE Debatable.
     # The license a slightly modified AGPL but still considered unfree by the
     # OSI for what seem like political reasons
@@ -1210,6 +1214,7 @@ lib.mapAttrs mkLicense ({
     fullName = "Sustainable Use License";
     url = "https://github.com/n8n-io/n8n/blob/master/LICENSE.md";
     free = false;
+    faircode = true;
     redistributable = false; # only free to redistribute "for non-commercial purposes"
   };
 
