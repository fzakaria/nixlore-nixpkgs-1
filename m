From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ilia: init at 3.1
Date: Fri, 07 Feb 2025 08:02:26 +0000
Message-ID: <380024.patch.e968a5d1bc6c@nixpkgs.nixlore.dev>
In-Reply-To: <380024@nixpkgs.nixlore.dev>
References: <380024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380024/commits/e968a5d1bc6cb576f989db634a1e3e53504f034e
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/il/ilia/package.nix b/pkgs/by-name/il/ilia/package.nix
index 364269ecd4d7..ca9a3eb8d4d9 100644
--- a/pkgs/by-name/il/ilia/package.nix
+++ b/pkgs/by-name/il/ilia/package.nix
@@ -65,4 +65,4 @@ stdenv.mkDerivation {
     mainProgram = "ilia";
     platforms = lib.platforms.all;
   };
-}
\ No newline at end of file
+}
