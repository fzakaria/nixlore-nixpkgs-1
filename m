From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] keycloak: mark with multiple knownVulnerabilities
Date: Tue, 28 May 2024 07:24:23 +0000
Message-ID: <315279.patch.e2497647b6c0@nixpkgs.nixlore.dev>
In-Reply-To: <315279@nixpkgs.nixlore.dev>
References: <315279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315279/commits/e2497647b6c05209d39385d403dbe4b88d38c110
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2023-0657
CVE-2023-6544
CVE-2023-6717
CVE-2023-6787
CVE-2024-1132
CVE-2024-1249
CVE-2024-2419
---
 pkgs/servers/keycloak/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
index 16e08aa82962..aed1dab21e9f 100644
--- a/pkgs/servers/keycloak/default.nix
+++ b/pkgs/servers/keycloak/default.nix
@@ -85,6 +85,15 @@ in stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = jre.meta.platforms;
     maintainers = with maintainers; [ ngerstle talyz ];
+    knownVulnerabilities = [
+      "CVE-2023-0657"
+      "CVE-2023-6544"
+      "CVE-2023-6717"
+      "CVE-2023-6787"
+      "CVE-2024-1132"
+      "CVE-2024-1249"
+      "CVE-2024-2419"
+    ];
   };
 
 }
