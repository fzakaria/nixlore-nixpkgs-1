From: "Robin" <github@spampert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add semtexerror
Date: Tue, 04 Mar 2025 14:14:56 +0000
Message-ID: <387018.patch.2a415323b103@nixpkgs.nixlore.dev>
In-Reply-To: <387018@nixpkgs.nixlore.dev>
References: <387018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387018/commits/2a415323b10393ac9f89c0b9b40efdea9c1c06dd
X-GitHub-Login: SemtexError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a17510c24908..302156268224 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21242,6 +21242,12 @@
     githubId = 33031;
     name = "Greg Pfeil";
   };
+  semtexerror = {
+    email = "github@spampert.com";
+    github = "SemtexError";
+    githubId = 8776314;
+    name = "Robin";
+  };
   sengaya = {
     email = "tlo@sengaya.de";
     github = "sengaya";
