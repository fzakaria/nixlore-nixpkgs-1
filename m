From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chatty: remove tomfitzhenry as maintainer
Date: Wed, 24 Apr 2024 14:12:32 +0000
Message-ID: <306542.patch.9d666d70df8f@nixpkgs.nixlore.dev>
In-Reply-To: <306542@nixpkgs.nixlore.dev>
References: <306542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306542/commits/9d666d70df8fb2a70a239aa3e6dd20fe47a027a6
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer use this, so am not best placed to maintain/test this.
---
 .../networking/instant-messengers/chatty/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/chatty/default.nix b/pkgs/applications/networking/instant-messengers/chatty/default.nix
index adacea2d019a..ea43f470e8bb 100644
--- a/pkgs/applications/networking/instant-messengers/chatty/default.nix
+++ b/pkgs/applications/networking/instant-messengers/chatty/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.gnome.org/World/Chatty";
     changelog = "https://gitlab.gnome.org/World/Chatty/-/blob/${src.rev}/NEWS";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dotlambda tomfitzhenry ];
+    maintainers = with maintainers; [ dotlambda ];
     platforms = platforms.linux;
   };
 }
