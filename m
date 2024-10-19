From: "Keaton Hasse" <git@keatonhasse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add keatonhasse
Date: Sat, 19 Oct 2024 21:15:28 +0000
Message-ID: <349865.patch.d4db7e9633c2@nixpkgs.nixlore.dev>
In-Reply-To: <349865@nixpkgs.nixlore.dev>
References: <349865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349865/commits/d4db7e9633c2e5d2f0bc478da053221a452d62dc
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Keaton Hasse <git@keatonhasse.com>
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bf22ce202add..74f1b43c9a7f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11096,6 +11096,14 @@
     githubId = 37185887;
     name = "Calvin Kim";
   };
+  keatonhasse = {
+    name = "Keaton Hasse";
+    email = git@keatonhasse.com";
+    matrix = "@keatonhasse:matrix.org";
+    github = "keatonhasse";
+    githubId = 27124586;
+    keys = [ { fingerprint = "754E B3C5 3D52 F2B4 69BD  F664 934F 4F13 A56B 63B0"; } ];
+  };
   keenanweaver = {
     email = "keenanweaver@protonmail.com";
     name = "Keenan Weaver";
