From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/licenses: add rsal
Date: Tue, 22 Apr 2025 08:28:38 +0000
Message-ID: <400776.patch.8f4080c3dbfd@nixpkgs.nixlore.dev>
In-Reply-To: <400776@nixpkgs.nixlore.dev>
References: <400776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400776/commits/8f4080c3dbfd3b8effcdc890c3971ade574adc8a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 301beb4ea4ae..a8b47701ca64 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1154,6 +1154,13 @@ lib.mapAttrs mkLicense (
       url = "https://github.com/LBNL-ETA/Radiance/blob/master/License.txt";
     };
 
+    rsal = {
+      fullName = "Redis Source Available License 2.0";
+      url = "https://redis.io/legal/rsalv2-agreement";
+      free = false;
+      redistributable = true;
+    };
+
     ruby = {
       spdxId = "Ruby";
       fullName = "Ruby License";
