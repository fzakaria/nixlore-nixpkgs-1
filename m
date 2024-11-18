From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] grc: remove AndersonTorres
Date: Mon, 18 Nov 2024 02:44:18 +0000
Message-ID: <356857.patch.2df2b3dc701f@nixpkgs.nixlore.dev>
In-Reply-To: <356857@nixpkgs.nixlore.dev>
References: <356857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356857/commits/2df2b3dc701f01f306aeb25ce593b6437d155677
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/grc/default.nix b/pkgs/tools/misc/grc/default.nix
index e080918f4c96..271ef5edfbf4 100644
--- a/pkgs/tools/misc/grc/default.nix
+++ b/pkgs/tools/misc/grc/default.nix
@@ -46,7 +46,7 @@ buildPythonApplication rec {
       beautifying your logfiles or output of commands.
     '';
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ azahi lovek323 AndersonTorres peterhoeg ];
+    maintainers = with maintainers; [ azahi lovek323 peterhoeg ];
     platforms = platforms.unix;
     mainProgram = "grc";
   };
