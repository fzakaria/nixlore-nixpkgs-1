From: "RemcoSchrijver" <remco.schrijver@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add remcoschrijver
Date: Mon, 05 Aug 2024 19:49:13 +0000
Message-ID: <332551.patch.54775c33ba99@nixpkgs.nixlore.dev>
In-Reply-To: <332551@nixpkgs.nixlore.dev>
References: <332551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332551/commits/54775c33ba996e3af6b20143b58d1166a7e71881
X-GitHub-Login: RemcoSchrijver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/nomachine-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/nomachine-client/default.nix b/pkgs/tools/admin/nomachine-client/default.nix
index 78685e067859..98a4e78711bd 100644
--- a/pkgs/tools/admin/nomachine-client/default.nix
+++ b/pkgs/tools/admin/nomachine-client/default.nix
@@ -88,7 +88,7 @@ in
         url = "https://www.nomachine.com/licensing-7";
         free = false;
       };
-      maintainers = with maintainers; [ talyz ];
+      maintainers = with maintainers; [ talyz remcoschrijver ];
       platforms = [ "x86_64-linux" "i686-linux" ];
     };
   }
