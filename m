From: "Rowan Skewes" <rowan.skewes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add rskew
Date: Mon, 19 May 2025 02:48:04 +0000
Message-ID: <408583.patch.045ceafca08a@nixpkgs.nixlore.dev>
In-Reply-To: <408583@nixpkgs.nixlore.dev>
References: <408583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408583/commits/045ceafca08a350b402f3a3ae60773b1490f7e88
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cbbdba9a9094..7d8e5e8a6d92 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21787,6 +21787,12 @@
     keys = [ { fingerprint = "6AE2 A847 23D5 6D98 5B34  0BC0 8E5F A470 9F69 E911"; } ];
     name = "Ralph Seichter";
   };
+  rskew = {
+    name = "Rowan Skewes";
+    email = "rowan.skewes@gmail.com";
+    github = "rskew";
+    githubId = 16100155;
+  };
   rski = {
     name = "rski";
     email = "rom.skiad+nix@gmail.com";
