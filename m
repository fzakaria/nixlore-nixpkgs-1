From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cyclonedx-cli: add team cyberus to maintainers
Date: Thu, 28 Nov 2024 13:18:03 +0000
Message-ID: <359842.patch.7ce5501df046@nixpkgs.nixlore.dev>
In-Reply-To: <359842@nixpkgs.nixlore.dev>
References: <359842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359842/commits/7ce5501df0460974a6286b5d7389743c4f241fbb
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclonedx-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cy/cyclonedx-cli/package.nix b/pkgs/by-name/cy/cyclonedx-cli/package.nix
index 06ff0b9c6b7c..2938acbc49af 100644
--- a/pkgs/by-name/cy/cyclonedx-cli/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-cli/package.nix
@@ -32,7 +32,7 @@ buildDotnetModule rec {
     description = "CycloneDX CLI tool for SBOM analysis, merging, diffs and format conversions";
     homepage = "https://github.com/CycloneDX/cyclonedx-cli";
     changelog = "https://github.com/CycloneDX/cyclonedx-cli/releases/tag/v${version}";
-    maintainers = with maintainers; [ thillux ];
+    maintainers = (with maintainers; [ thillux ]) ++ teams.cyberus.members;
     license = licenses.asl20;
     platforms = with platforms; (linux ++ darwin);
     mainProgram = "cyclonedx";
