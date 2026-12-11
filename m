From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/41] azure-cli-extensions.resiliency: init at 1.0.0b1
Date: Fri, 11 Dec 2026 20:45:50 +0000
Message-ID: <601023.patch.0cbdd0a680b5@nixpkgs.nixlore.dev>
In-Reply-To: <601023@nixpkgs.nixlore.dev>
References: <601023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601023/commits/0cbdd0a680b5b9cfca754e5c6377df4f2a70a1de
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 9b8293e12827..aeab989a71d7 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -1035,6 +1035,13 @@
     "hash": "sha256-ZJ8IawIwXRQvLwjqlvUqMioWWm8qlY8yh/U1UJOKuRI=",
     "description": "Microsoft Azure Command-Line Tools Reservation Extension"
   },
+  "resiliency": {
+    "pname": "resiliency",
+    "version": "1.0.0b1",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/resiliency-1.0.0b1-py3-none-any.whl",
+    "hash": "sha256-VbmFecpZQlcvkqDIJzND15Dj208AfNi07eK9xpwGd2Y=",
+    "description": "Microsoft Azure Command-Line Tools Resiliency Extension"
+  },
   "resource-graph": {
     "pname": "resource-graph",
     "version": "2.1.1",
