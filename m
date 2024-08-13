From: "DaRacci" <me@racci.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add racci
Date: Tue, 13 Aug 2024 17:59:07 +0000
Message-ID: <334445.patch.7d2f0381d632@nixpkgs.nixlore.dev>
In-Reply-To: <334445@nixpkgs.nixlore.dev>
References: <334445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334445/commits/7d2f0381d632ccb8f69a9986fd8ad2d577818ee0
X-GitHub-Login: computerdane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ada6cd24065f..459bf84cae84 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17190,6 +17190,12 @@
     githubId = 131856;
     name = "Arnout Engelen";
   };
+  racci = {
+    name = "James Draycott";
+    email = "me@racci.dev";
+    github = "DaRacci";
+    githubId = 90304606;
+  };
   raehik = {
     email = "thefirstmuffinman@gmail.com";
     github = "raehik";
