From: "Yingchi Long" <i@lyc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fixup typo
Date: Mon, 10 Jun 2024 02:24:36 +0000
Message-ID: <318673.patch.d7e55e7d5498@nixpkgs.nixlore.dev>
In-Reply-To: <318673@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673/commits/d7e55e7d5498d05cc6463a8a994cf86c70792ad5
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27e68ad2eb7d..0b6f543d8757 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35262,7 +35262,7 @@ with pkgs;
     vscodium-fhs = vscodium.fhs;
     vscodium-fhsWithPackages = vscodium.fhsWithPackages;
   })
-  vscode vschde-fhs vscode-fhsWithPackages vscode-with-extensions
+  vscode vscode-fhs vscode-fhsWithPackages vscode-with-extensions
   vscode-utils
   vscode-extensions
   vscodium vscodium-fhs vscodium-fhsWithPackages
