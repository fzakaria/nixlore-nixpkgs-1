From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.metaphlan-unwrapped: init
Date: Mon, 13 May 2024 20:33:52 +0000
Message-ID: <311463.patch.be33f6395c71@nixpkgs.nixlore.dev>
In-Reply-To: <311463@nixpkgs.nixlore.dev>
References: <311463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311463/commits/be33f6395c717326afe9c79915882a924e5218d4
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d56b774625e9..1c2a22b3882d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7779,6 +7779,10 @@ self: super: with self; {
 
   metaphlan = callPackage ../development/python-modules/metaphlan { };
 
+  metaphlan-unwrapped = callPackage ../development/python-modules/metaphlan {
+    metaphlan-db = null;
+  };
+
   metar = callPackage ../development/python-modules/metar { };
 
   metawear = callPackage ../development/python-modules/metawear { };
