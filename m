From: "Hannah Izzie Gesser" <hannah@totient.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add void
Date: Tue, 17 Jun 2025 00:55:29 +0000
Message-ID: <417396.patch.24e1e34a628c@nixpkgs.nixlore.dev>
In-Reply-To: <417396@nixpkgs.nixlore.dev>
References: <417396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417396/commits/24e1e34a628c49db1c82ecc3f23768eea85ce66f
X-GitHub-Login: 497a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ca444cecfd5..8390087f5667 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26444,6 +26444,13 @@
     name = "Volker Diels-Grabsch";
     keys = [ { fingerprint = "A7E6 9C4F 69DC 5D6C FC84  EE34 A29F BD51 5F89 90AF"; } ];
   };
+  void = {
+    email = "hannah@totient.eu";
+    name = "Hannah Izzie Gesser";
+    github = "497a";
+    githubId = 39408844;
+    keys = [ { fingerprint = "AB27 F5D1 136B 20D3 149F  BCC0 0389 4517 31A3 ADDD"; } ];
+  };
   voidless = {
     email = "julius.schmitt@yahoo.de";
     github = "bratorange";
