From: "alina sireneva" <alina@tei.su>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ablog: fixed build
Date: Tue, 21 May 2024 11:17:16 +0000
Message-ID: <313369.patch.bdeb81bfa658@nixpkgs.nixlore.dev>
In-Reply-To: <313369@nixpkgs.nixlore.dev>
References: <313369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313369/commits/bdeb81bfa6583899ea2c09fd2e969c8b13fb7b37
X-GitHub-Login: teidesu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ablog/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/ablog/default.nix b/pkgs/applications/misc/ablog/default.nix
index 67b21e5199de..d64c3fb36e78 100644
--- a/pkgs/applications/misc/ablog/default.nix
+++ b/pkgs/applications/misc/ablog/default.nix
@@ -27,6 +27,7 @@ python3.pkgs.buildPythonApplication rec {
     python-dateutil
     sphinx
     watchdog
+    defusedxml
   ];
 
   nativeCheckInputs = with python3.pkgs; [
