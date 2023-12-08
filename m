From: "Samuel Grayson" <sam@samgrayson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Add passthru to Firefox
Date: Fri, 08 Dec 2023 20:25:11 +0000
Message-ID: <272985.patch.6b49b5db9a97@nixpkgs.nixlore.dev>
In-Reply-To: <272985@nixpkgs.nixlore.dev>
References: <272985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272985/commits/6b49b5db9a977f507c50e481145cb6829fa986f6
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 3787c618a6aa..93c6b33df816 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -18,6 +18,7 @@
 , extraBuildInputs ? []
 , extraMakeFlags ? []
 , extraPassthru ? {}
+, passthru ? {}
 , tests ? []
 }:
 
