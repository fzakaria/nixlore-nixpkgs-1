From: "Kim Eik" <kim@heldig.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add netbrain
Date: Tue, 27 May 2025 10:30:05 +0000
Message-ID: <411357.patch.624e68e8aa9e@nixpkgs.nixlore.dev>
In-Reply-To: <411357@nixpkgs.nixlore.dev>
References: <411357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411357/commits/624e68e8aa9eebedca3b5f41c06b0493dc17d322
X-GitHub-Login: netbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9eee54879c60..59aa56e0cf55 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18170,6 +18170,12 @@
     githubId = 15304894;
     keys = [ { fingerprint = "F729 2594 6F58 0B05 8FB3  F271 9C55 E636 426B 40A9"; } ];
   };
+  netbrain = {
+    email = "kim@heldig.org";
+    github = "netbrain";
+    githubId = 341643;
+    name = "Kim Eik";
+  };
   netcrns = {
     email = "jason.wing@gmx.de";
     github = "netcrns";
