From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] wooting-udev-rules: remove davidtwco as maintainer
Date: Mon, 24 Mar 2025 14:36:05 +0000
Message-ID: <392726.patch.9048595572fe@nixpkgs.nixlore.dev>
In-Reply-To: <392726@nixpkgs.nixlore.dev>
References: <392726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392726/commits/9048595572fe7400b0ef648f80c5c16dc750bb04
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wooting-udev-rules/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wo/wooting-udev-rules/package.nix b/pkgs/by-name/wo/wooting-udev-rules/package.nix
index 837668aa3edb..fabf716e3a51 100644
--- a/pkgs/by-name/wo/wooting-udev-rules/package.nix
+++ b/pkgs/by-name/wo/wooting-udev-rules/package.nix
@@ -19,7 +19,6 @@ stdenv.mkDerivation {
     platforms = platforms.linux;
     license = "unknown";
     maintainers = with maintainers; [
-      davidtwco
       returntoreality
     ];
   };
