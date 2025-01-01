From: "Carter Davis" <carterd1016@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add orvitpng
Date: Wed, 01 Jan 2025 10:01:14 +0000
Message-ID: <369915.patch.fa9d8e191402@nixpkgs.nixlore.dev>
In-Reply-To: <369915@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915/commits/fa9d8e19140289343a260b39039295a714f7caf9
X-GitHub-Login: orvitpng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3d5ce0f4d991..459b393071a1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17577,6 +17577,12 @@
     githubId = 7820716;
     name = "orthros";
   };
+  orvitpng = {
+    name = "Carter Davis";
+    email = "carterd1016@gmail.com";
+    githubId = 55005263;
+    keys = [ { fingerprint = "8745 5F03 93C6 45FA 5E22  8CCE 8885 4F72 6DDF 8373"; } ];
+  };
   orzklv = {
     email = "sakhib@orzklv.uz";
     github = "orzklv";
