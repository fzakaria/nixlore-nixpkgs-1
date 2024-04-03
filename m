From: "Alice Carroll" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add caralice
Date: Wed, 03 Apr 2024 01:33:21 +0000
Message-ID: <301105.patch.e81b4c07ac87@nixpkgs.nixlore.dev>
In-Reply-To: <301105@nixpkgs.nixlore.dev>
References: <301105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301105/commits/e81b4c07ac872cb80e1ab01ecc9b900b4fe4788d
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9891026580b9..8c50bdc8b904 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3134,6 +3134,16 @@
     github = "CaptainJawZ";
     githubId = 43111068;
   };
+  caralice = {
+    name = "Alice Carroll";
+    email = "nix@alice-carroll.pet";
+    github = "thecaralice";
+    githubId = 43097806;
+    keys = [
+      { fingerprint = "C7EA B182 2AB1 246C 0FB8  DD72 0514 0B67 902C D3AF"; }
+      { fingerprint = "DA77 EDDB 4AF5 244C 665E  9176 A05E A86A 5834 1AA8"; }
+    ];
+  };
   CardboardTurkey = {
     name = "Kiran Ostrolenk";
     email = "kiran@ostrolenk.co.uk";
