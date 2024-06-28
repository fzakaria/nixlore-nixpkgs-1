From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafana-alloy: add azahi to maintainers
Date: Fri, 28 Jun 2024 13:49:07 +0000
Message-ID: <323160.patch.f95f4367db92@nixpkgs.nixlore.dev>
In-Reply-To: <323160@nixpkgs.nixlore.dev>
References: <323160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323160/commits/f95f4367db92a84203a80d08e4ed27249a238f43
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-alloy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 29e4622210c9..3c22d8c76a51 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -120,7 +120,7 @@ buildGoModule rec {
     mainProgram = "alloy";
     license = licenses.asl20;
     homepage = "https://grafana.com/oss/alloy";
-    maintainers = with maintainers; [ flokli emilylange hbjydev ];
+    maintainers = with maintainers; [ azahi flokli emilylange hbjydev ];
     platforms = platforms.unix;
   };
 }
