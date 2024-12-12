From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] adobe-reader: add mainProgram
Date: Thu, 12 Dec 2024 12:36:15 +0000
Message-ID: <364580.patch.4e81db679e87@nixpkgs.nixlore.dev>
In-Reply-To: <364580@nixpkgs.nixlore.dev>
References: <364580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364580/commits/4e81db679e8776af71f664fac129b10ae703ceb6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/adobe-reader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/adobe-reader/default.nix b/pkgs/applications/misc/adobe-reader/default.nix
index 5a2ef03ac313..b98b427740a6 100644
--- a/pkgs/applications/misc/adobe-reader/default.nix
+++ b/pkgs/applications/misc/adobe-reader/default.nix
@@ -94,5 +94,6 @@ stdenv.mkDerivation rec {
     ];
     platforms = [ "i686-linux" ];
     maintainers = with lib.maintainers; [ onny ];
+    mainProgram = "acroread";
   };
 }
