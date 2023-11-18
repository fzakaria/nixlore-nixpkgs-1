From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/95] perlPackages.TextLayout: cleanups
Date: Sat, 18 Nov 2023 21:37:29 +0000
Message-ID: <268374.patch.479d461a1907@nixpkgs.nixlore.dev>
In-Reply-To: <268374@nixpkgs.nixlore.dev>
References: <268374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268374/commits/479d461a1907d81cb74e43c3a84424dcaa19ea27
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1c872b0d5209..5c07a93e7f4e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26581,6 +26581,7 @@ with self; {
       hash = "sha256-em3iICQurst9ZJWIFD1P4VHzQ7VtPXPBkyn8csc34yE=";
     };
     buildInputs = [ IOString PDFAPI2 ];
+    propagatedBuildInputs = [ ObjectPad ];
     meta = {
       description = "Pango style markup formatting";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
