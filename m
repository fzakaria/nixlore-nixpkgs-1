From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! svndumpsanitizer: init at 2.0.7
Date: Sat, 20 Jan 2024 19:14:07 +0000
Message-ID: <282398.patch.85d25223fa9c@nixpkgs.nixlore.dev>
In-Reply-To: <282398@nixpkgs.nixlore.dev>
References: <282398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282398/commits/85d25223fa9c68c50064e0967e82216c7c7f45f2
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svndumpsanitizer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sv/svndumpsanitizer/package.nix b/pkgs/by-name/sv/svndumpsanitizer/package.nix
index a8397cf52db1..ddce4cc35022 100644
--- a/pkgs/by-name/sv/svndumpsanitizer/package.nix
+++ b/pkgs/by-name/sv/svndumpsanitizer/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Alternative to svndumpfilter that discovers which nodes should actually be kept";
     homepage = "https://miria.homelinuxserver.org/svndumpsanitizer";
+    downloadPage = "https://github.com/dsuni/svndumpsanitizer";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ lafrenierejm ];
     mainProgram = "svndumpsanitizer";
