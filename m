From: "Underknowledge" <20793849+Underknowledge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] typo prometheus-redfish-exporter package.nix
Date: Wed, 21 Aug 2024 12:50:27 +0000
Message-ID: <336321.patch.697c17aa69c9@nixpkgs.nixlore.dev>
In-Reply-To: <336321@nixpkgs.nixlore.dev>
References: <336321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336321/commits/697c17aa69c922ade45ad7ce1b6d1e09d8beced7
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-redfish-exporter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix b/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix
index 6864852042f3..7cb0866c5789 100644
--- a/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix
@@ -31,7 +31,7 @@ buildGoModule rec {
     mainProgram = "redfish_exporter";
     homepage = "https://github.com/jenningsloy318/redfish_exporter";
     license = licenses.asl20;
-    maintainers = with maintainers; [ Underknowledge ];
+    maintainers = with maintainers; [ underknowledge ];
     platforms = platforms.linux;
   };
 }
