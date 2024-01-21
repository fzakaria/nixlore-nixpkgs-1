From: "Hugo Melder" <service@hugomelder.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/os-specific/linux/mwecocapture/default.nix
Date: Sun, 21 Jan 2024 19:39:07 +0000
Message-ID: <282675.patch.b15aa0800b04@nixpkgs.nixlore.dev>
In-Reply-To: <282675@nixpkgs.nixlore.dev>
References: <282675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282675/commits/b15aa0800b04ca42b2e54f6c3ae38266a608c754
X-GitHub-Login: hmelder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/os-specific/linux/mwecocapture/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/mwecocapture/default.nix b/pkgs/os-specific/linux/mwecocapture/default.nix
index f9c587ab5e95..808d519122d2 100644
--- a/pkgs/os-specific/linux/mwecocapture/default.nix
+++ b/pkgs/os-specific/linux/mwecocapture/default.nix
@@ -53,5 +53,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfreeRedistributable;
     maintainers = with maintainers; [ hmelder ];
     platforms = platforms.linux;
+    mainProgram = "mweco-info";
   };
 }
