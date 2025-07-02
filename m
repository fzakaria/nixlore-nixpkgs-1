From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add NVPLv7+
Date: Wed, 02 Jul 2025 07:00:20 +0000
Message-ID: <421700.patch.59091e107b93@nixpkgs.nixlore.dev>
In-Reply-To: <421700@nixpkgs.nixlore.dev>
References: <421700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421700/commits/59091e107b93750a9d4d744d882d0fb16b3c25c1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 7204e5e539c6..a4b2bca7788d 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1074,6 +1074,14 @@ lib.mapAttrs mkLicense (
       redistributable = true;
     };
 
+    nvpl7Plus = {
+      shortName = "NVPLv7+";
+      fullName = "Nonviolent Public License v7 or later";
+      url = "https://git.pixie.town/thufie/npl-builder/src/branch/main/nvpl.md";
+      free = false;
+      redistributable = true;
+    };
+
     obsidian = {
       fullName = "Obsidian End User Agreement";
       url = "https://obsidian.md/eula";
