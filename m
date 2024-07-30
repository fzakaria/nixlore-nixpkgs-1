From: "purrpurrn" <scrcpynovideoaudiocodecraw+hdmzwl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udiskie: add meta.mainProgram
Date: Tue, 30 Jul 2024 17:44:37 +0000
Message-ID: <331134.patch.f9d2af12873a@nixpkgs.nixlore.dev>
In-Reply-To: <331134@nixpkgs.nixlore.dev>
References: <331134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331134/commits/f9d2af12873aa670e64d7be3aa4e285021ba08c2
X-GitHub-Login: purrpurrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/udiskie/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/udiskie/default.nix b/pkgs/applications/misc/udiskie/default.nix
index 58fa8054c67d..bb6a89d85df8 100644
--- a/pkgs/applications/misc/udiskie/default.nix
+++ b/pkgs/applications/misc/udiskie/default.nix
@@ -107,5 +107,6 @@ python3Packages.buildPythonApplication rec {
     '';
     license = licenses.mit;
     maintainers = with maintainers; [ AndersonTorres dotlambda ];
+    mainProgram = "udiskie";
   };
 }
