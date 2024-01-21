From: "Naser Aleisa" <aleisa.naser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thonny: add dependency dbus-next
Date: Sun, 21 Jan 2024 07:33:58 +0000
Message-ID: <282511.patch.a9119a21ee88@nixpkgs.nixlore.dev>
In-Reply-To: <282511@nixpkgs.nixlore.dev>
References: <282511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282511/commits/a9119a21ee8895da47d68a6b35fe7224fe56fd17
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/thonny/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/thonny/default.nix b/pkgs/applications/editors/thonny/default.nix
index 2eae992a36c6..53609df972c2 100644
--- a/pkgs/applications/editors/thonny/default.nix
+++ b/pkgs/applications/editors/thonny/default.nix
@@ -34,6 +34,7 @@ buildPythonApplication rec {
     pyperclip
     asttokens
     send2trash
+    dbus-next
   ];
 
   preInstall = ''
