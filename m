From: "Luna Perego" <husky@husky.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add husky
Date: Thu, 27 Jun 2024 07:56:01 +0000
Message-ID: <322835.patch.312506638cd9@nixpkgs.nixlore.dev>
In-Reply-To: <322835@nixpkgs.nixlore.dev>
References: <322835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322835/commits/312506638cd985f4567bc5319f304cb0dbdd611d
X-GitHub-Login: huskyistaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 42c7571ea286..feba9cd3857e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8263,6 +8263,13 @@
     githubId = 6109326;
     name = "David Hummel";
   };
+  husky = {
+    email = "husky@husky.sh";
+    github = "huskyistaken";
+    githubId = 20684258;
+    name = "Luna Perego";
+    keys = [ { fingerprint = "09E4 B981 9B93 5B0C 0B91  1274 0578 7332 9217 08FF"; } ];
+  };
   huyngo = {
     email = "huyngo@disroot.org";
     github = "Huy-Ngo";
