From: "matt1432" <matt@nelim.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/spotifyd: change maintainer
Date: Thu, 19 Sep 2024 00:18:27 +0000
Message-ID: <342913.patch.36398566a475@nixpkgs.nixlore.dev>
In-Reply-To: <342913@nixpkgs.nixlore.dev>
References: <342913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342913/commits/36398566a475dbfaf57a57e0b65f662a994a4d30
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/spotifyd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index ade39826f87e..5518dc84c31b 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -98,5 +98,5 @@ in
     };
   };
 
-  meta.maintainers = [ maintainers.anderslundstedt ];
+  meta.maintainers = [ maintainers.matt1432 ];
 }
