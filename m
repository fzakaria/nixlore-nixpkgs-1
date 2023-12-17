From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yazi: add mainProgram in meta
Date: Sun, 17 Dec 2023 17:52:29 +0000
Message-ID: <275036.patch.19b1e6c11fc3@nixpkgs.nixlore.dev>
In-Reply-To: <275036@nixpkgs.nixlore.dev>
References: <275036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275036/commits/19b1e6c11fc3c474cbbc8c0c1a5a807a3434fe9e
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/yazi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/file-managers/yazi/default.nix b/pkgs/applications/file-managers/yazi/default.nix
index cd0476c1e00d..9f446b38d12a 100644
--- a/pkgs/applications/file-managers/yazi/default.nix
+++ b/pkgs/applications/file-managers/yazi/default.nix
@@ -74,5 +74,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/sxyazi/yazi";
     license = licenses.mit;
     maintainers = with maintainers; [ xyenon matthiasbeyer ];
+    mainProgram = "yazi";
   };
 }
