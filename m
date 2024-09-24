From: "Thom" <136716995+thom-cameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add mainProgram to meta block
Date: Tue, 24 Sep 2024 13:17:35 +0000
Message-ID: <344212.patch.c162d85e5dad@nixpkgs.nixlore.dev>
In-Reply-To: <344212@nixpkgs.nixlore.dev>
References: <344212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344212/commits/c162d85e5dad85fd92f0931b8db8f8d48fd53e3e
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/isw/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/isw/default.nix b/pkgs/tools/misc/isw/default.nix
index a97dde5c11f3..8445c9de4b21 100644
--- a/pkgs/tools/misc/isw/default.nix
+++ b/pkgs/tools/misc/isw/default.nix
@@ -21,5 +21,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://gitlab.com/thom-cameron/isw";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ thom-cameron ];
+    mainProgram = "isw";
   };
 }
