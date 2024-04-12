From: "Semnodime" <Semnodime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update sha256 hash in default.nix
Date: Fri, 12 Apr 2024 02:51:00 +0000
Message-ID: <303513.patch.b22288303763@nixpkgs.nixlore.dev>
In-Reply-To: <303513@nixpkgs.nixlore.dev>
References: <303513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303513/commits/b22288303763aba7f9d1416a1d1d5a505f3778b5
X-GitHub-Login: Semnodime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update hash to match the current (altered) release.
---
 pkgs/development/tools/analysis/rizin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
index e298b1690405..3433dc3a0371 100644
--- a/pkgs/development/tools/analysis/rizin/default.nix
+++ b/pkgs/development/tools/analysis/rizin/default.nix
@@ -31,7 +31,7 @@ let rizin = stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/rizinorg/rizin/releases/download/v${version}/rizin-src-v${version}.tar.xz";
-    hash = "sha256-/P8/tFrit14/YEvHoIB24yLm4U3veQmBhjeAZcyzWCo=";
+    hash = "sha256-6vnkOl2heENHp0ZyTllDj0oWlNyh5ipQCSAJ8BcuH2w=";
   };
 
   mesonFlags = [
