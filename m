From: "Thom Cameron" <thomcm@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Run nixfmt
Date: Tue, 24 Sep 2024 12:58:17 +0000
Message-ID: <344207.patch.6e3ebddc7cc5@nixpkgs.nixlore.dev>
In-Reply-To: <344207@nixpkgs.nixlore.dev>
References: <344207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344207/commits/6e3ebddc7cc531f775568f5d9274b628ee3ac8ac
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isw/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isw/default.nix b/pkgs/by-name/is/isw/default.nix
index 5665794d3024..5a071899ce7b 100644
--- a/pkgs/by-name/is/isw/default.nix
+++ b/pkgs/by-name/is/isw/default.nix
@@ -20,6 +20,6 @@ rustPlatform.buildRustPackage rec {
     description = "a simple terminal stopwatch application";
     homepage = "https://gitlab.com/thom-cameron/isw";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [thom-cameron];
+    maintainers = with maintainers; [ thom-cameron ];
   };
 }
