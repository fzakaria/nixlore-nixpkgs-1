From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deskflow: flag with knownVulnerabilities
Date: Thu, 26 Dec 2024 17:10:44 +0000
Message-ID: <368382.patch.9091a7d76ed4@nixpkgs.nixlore.dev>
In-Reply-To: <368382@nixpkgs.nixlore.dev>
References: <368382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368382/commits/9091a7d76ed4a78e1cc359652a8760a406813d00
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deskflow/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index 222396e3240e..9fdbfed8b441 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -114,5 +114,12 @@ stdenv.mkDerivation rec {
       licenses.openssl
     ];
     platforms = lib.platforms.linux;
+    knownVulnerabilities = [
+      "CVE-2021-42072"
+      "CVE-2021-42073"
+      "CVE-2021-42074"
+      "CVE-2021-42075"
+      "CVE-2021-42076"
+    ];
   };
 }
