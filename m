From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] regolith-rofication: init at 1.5.0
Date: Mon, 10 Mar 2025 06:40:01 +0000
Message-ID: <388609.patch.ac5eb4038f64@nixpkgs.nixlore.dev>
In-Reply-To: <388609@nixpkgs.nixlore.dev>
References: <388609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388609/commits/ac5eb4038f645b67df393974795b30ae85cd5c20
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regolith-rofication/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/re/regolith-rofication/package.nix b/pkgs/by-name/re/regolith-rofication/package.nix
index ddf5f256ce47..56b48fc4c47d 100644
--- a/pkgs/by-name/re/regolith-rofication/package.nix
+++ b/pkgs/by-name/re/regolith-rofication/package.nix
@@ -23,6 +23,5 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/regolith-linux/regolith-rofication";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ sandptel ];
-    mainProgram = "rofication-daemon";
   };
 }
