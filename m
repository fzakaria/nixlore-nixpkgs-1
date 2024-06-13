From: "Alexandre Cavalheiro S. Tiago da Silva" <contact@thewizard.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: adding wizardlink
Date: Thu, 13 Jun 2024 07:18:10 +0000
Message-ID: <319501.patch.23c18c349b5a@nixpkgs.nixlore.dev>
In-Reply-To: <319501@nixpkgs.nixlore.dev>
References: <319501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319501/commits/23c18c349b5a1ffc3f791f9ec4b27dfb77e3f235
X-GitHub-Login: wizardlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1c7e1e59ac27..09b4cbe291bf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22303,6 +22303,15 @@
       fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE";
     }];
   };
+  wizardlink = {
+    name = "wizardlink";
+    email = "contact@thewizard.link";
+    github = "wizardlink";
+    githubId = 26727907;
+    keys = [{
+      fingerprint = "A1D3 A2B4 E14B D7C0 445B  B749 A576 7B54 367C FBDF";
+    }];
+  };
   wizeman = {
     email = "rcorreia@wizy.org";
     github = "wizeman";
