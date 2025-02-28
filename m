From: "totaltaxamount" <shieldscoen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: Add totaltax to maintainers
Date: Fri, 28 Feb 2025 05:45:51 +0000
Message-ID: <385735.patch.fde6d9020a8c@nixpkgs.nixlore.dev>
In-Reply-To: <385735@nixpkgs.nixlore.dev>
References: <385735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385735/commits/fde6d9020a8ca3e00caa38b7bfddde46ffb573cc
X-GitHub-Login: TotalTaxAmount
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 68887b5cd8bb..f2bc6630f048 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27576,6 +27576,12 @@
     githubId = 70387628;
     name = "Basil Keeler";
   };
+  totaltax = {
+    email = "shieldscoen@gmail.com";
+    github = "TotalTaxAmount";
+    githubId = 64336456;
+    keys = [ { fingerprint = "F86D D3C4 3118 758B A5A3  D3A9 718C E018 D826 D164"; } ];
+  };
   totoroot = {
     name = "Matthias Thym";
     email = "git@thym.at";
