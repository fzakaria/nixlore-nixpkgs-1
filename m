From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] homepage-dashboard: remove unused arguments
Date: Wed, 17 Apr 2024 08:51:06 +0000
Message-ID: <304750.patch.4a061aa69006@nixpkgs.nixlore.dev>
In-Reply-To: <304750@nixpkgs.nixlore.dev>
References: <304750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304750/commits/4a061aa690062c3ccd3bc1a9d7ea704e5fd9b01c
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/homepage-dashboard/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
index fcb2c27e7690..a3144a12866f 100644
--- a/pkgs/servers/homepage-dashboard/default.nix
+++ b/pkgs/servers/homepage-dashboard/default.nix
@@ -6,8 +6,6 @@
 , cctools
 , IOKit
 , lib
-, fetchpatch
-, makeBinaryWrapper
 , nixosTests
 , enableLocalIcons ? false
 , nix-update-script
