From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] arduino-cli: add sfrijters as maintainer
Date: Tue, 02 Jul 2024 17:05:22 +0000
Message-ID: <324097.patch.e2e79e760977@nixpkgs.nixlore.dev>
In-Reply-To: <324097@nixpkgs.nixlore.dev>
References: <324097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324097/commits/e2e79e76097756304102e7813d2b03cb144aa9e4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/arduino/arduino-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/embedded/arduino/arduino-cli/default.nix b/pkgs/development/embedded/arduino/arduino-cli/default.nix
index ee77ab223db9..db433d4daa5e 100644
--- a/pkgs/development/embedded/arduino/arduino-cli/default.nix
+++ b/pkgs/development/embedded/arduino/arduino-cli/default.nix
@@ -68,7 +68,7 @@ let
       mainProgram = "arduino-cli";
       changelog = "https://github.com/arduino/arduino-cli/releases/tag/${version}";
       license = licenses.gpl3Only;
-      maintainers = with maintainers; [ ryantm ];
+      maintainers = with maintainers; [ ryantm sfrijters ];
     };
 
   };
