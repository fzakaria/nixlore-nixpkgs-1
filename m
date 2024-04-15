From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] handheld-daemon: add toast to maintainers
Date: Mon, 15 Apr 2024 21:31:30 +0000
Message-ID: <304377.patch.8af7d4fcb8a3@nixpkgs.nixlore.dev>
In-Reply-To: <304377@nixpkgs.nixlore.dev>
References: <304377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304377/commits/8af7d4fcb8a35f67eb94b632361e80654410f505
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index bb0c9d65bfe1..89f4e6e6e04b 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -48,7 +48,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "Linux support for handheld gaming devices like the Legion Go, ROG Ally, and GPD Win";
     platforms = platforms.linux;
     license = licenses.mit;
-    maintainers = with maintainers; [ appsforartists ];
+    maintainers = with maintainers; [ appsforartists toast ];
     mainProgram = "hhd";
   };
 }
