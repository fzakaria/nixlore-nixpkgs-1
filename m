From: "Nydragon" <6582485n@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add nydragon
Date: Thu, 16 May 2024 16:42:15 +0000
Message-ID: <312259.patch.34ced045af8f@nixpkgs.nixlore.dev>
In-Reply-To: <312259@nixpkgs.nixlore.dev>
References: <312259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312259/commits/34ced045af8f49eea6ffb5ead7dc0c198e668ddb
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0c4c9a5a17ac..f25c5727018c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14956,6 +14956,13 @@
     github = "nyawox";
     githubId = 93813719;
   };
+  nydragon = {
+    name = "nydragon";
+    github = "nydragon";
+    email = "nix@ccnlc.eu";
+    githubId = 56591727;
+    keys = [ { fingerprint = "25FF 8464 F062 7EC0 0129 6A43 14AA 30A8 65EA 1209"; } ];
+  };
   nzbr = {
     email = "nixos@nzbr.de";
     github = "nzbr";
