From: "Rishik Yalamanchili" <73787402+Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wluma: add Rishik-Y to maintainers
Date: Fri, 27 Dec 2024 16:41:00 +0000
Message-ID: <368586.patch.960ff3895f17@nixpkgs.nixlore.dev>
In-Reply-To: <368586@nixpkgs.nixlore.dev>
References: <368586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368586/commits/960ff3895f17718061a42dc3b8f029ca47397061
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wluma/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wl/wluma/package.nix b/pkgs/by-name/wl/wluma/package.nix
index 7766c8fce366..5e1f26096f7f 100644
--- a/pkgs/by-name/wl/wluma/package.nix
+++ b/pkgs/by-name/wl/wluma/package.nix
@@ -77,6 +77,7 @@ rustPlatform.buildRustPackage rec {
       yshym
       jmc-figueira
       atemu
+      Rishik-Y
     ];
     platforms = platforms.linux;
     mainProgram = "wluma";
