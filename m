From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xpdf: added new CVEs
Date: Sat, 22 Jun 2024 20:38:12 +0000
Message-ID: <321829.patch.8252d108b83c@nixpkgs.nixlore.dev>
In-Reply-To: <321829@nixpkgs.nixlore.dev>
References: <321829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321829/commits/8252d108b83ca08adf243390f39b88a1f795f549
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xpdf/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
index 8467d290ccee..2315810e03ff 100644
--- a/pkgs/applications/misc/xpdf/default.nix
+++ b/pkgs/applications/misc/xpdf/default.nix
@@ -77,6 +77,13 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ sikmir ];
     knownVulnerabilities = [
       "CVE-2023-26930"
+      "CVE-2024-2971"
+      "CVE-2024-3247"
+      "CVE-2024-3248"
+      "CVE-2024-3900"
+      "CVE-2024-4141"
+      "CVE-2024-4568"
+      "CVE-2024-4976"
     ];
   };
 }
