From: "Louis Dalibard" <louis.dalibard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add ontake to maintainers
Date: Sat, 21 Jun 2025 07:18:31 +0000
Message-ID: <418652.patch.43d7e1a44718@nixpkgs.nixlore.dev>
In-Reply-To: <418652@nixpkgs.nixlore.dev>
References: <418652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418652/commits/43d7e1a447182f26a11957873f5f851a0c4aad2b
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3951c245165c..7ae9a272aa28 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18433,6 +18433,14 @@
     githubId = 107261;
     name = "Andrey Kuznetsov";
   };
+  ontake = {
+    name = "Louis Dalibard";
+    email = "ontake@ontake.dev";
+    github = "make-42";
+    githubId = 17462236;
+    matrix = "@ontake:matrix.ontake.dev";
+    keys = [ { fingerprint = "36BC 916D DD4E B1EE EE82 4BBF DC95 900F 6DA7 9992"; } ];
+  };
   onthestairs = {
     email = "austinplatt@gmail.com";
     github = "onthestairs";
