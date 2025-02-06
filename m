From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.22.1310 -> 0.22.1447
Date: Thu, 06 Feb 2025 20:29:42 +0000
Message-ID: <379903.patch.ecdf09d4e91d@nixpkgs.nixlore.dev>
In-Reply-To: <379903@nixpkgs.nixlore.dev>
References: <379903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379903/commits/ecdf09d4e91dfe048e70e532ca6189e96c4c4924
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix |  4 ++--
 pkgs/servers/jackett/deps.json   | 10 ----------
 2 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index c7bb32371dcf..30106423949b 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -11,13 +11,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.22.1310";
+  version = "0.22.1447";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha512-sdAhwqM46ULgqhwd6qU4ZlmrSWqapJ9MhDAMH/E96kBXXPq5VAPaVe8lKWnJbhDK8lYiVEfcEtcKZFON/uTeRQ==";
+    hash = "sha512-spmMAfyNZ0/RR1GExMnQCUL+ocr1Oj/NtEFc6lYmHoVkh/xMRn1QUh5ranKdsUGP5a7H3jq749MnA7w3ZrE2jA==";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
diff --git a/pkgs/servers/jackett/deps.json b/pkgs/servers/jackett/deps.json
index e024717368a3..5fc714ca5705 100644
--- a/pkgs/servers/jackett/deps.json
+++ b/pkgs/servers/jackett/deps.json
@@ -54,21 +54,11 @@
     "version": "8.0.11",
     "hash": "sha256-xEIbxQbMcTvkzNw7KKeYOK9wNMShbTAzhx7DR8QMrvM="
   },
-  {
-    "pname": "Microsoft.AspNetCore.DataProtection",
-    "version": "2.2.0",
-    "hash": "sha256-/aEB1KEQDlBdB2MXG9q/YsOLnGv49uV6D753gsBdnyY="
-  },
   {
     "pname": "Microsoft.AspNetCore.DataProtection",
     "version": "8.0.11",
     "hash": "sha256-hetvscFzzsXkbUfUTXdwoOQFMp5lU4P3klOiOqjWtGc="
   },
-  {
-    "pname": "Microsoft.AspNetCore.DataProtection.Abstractions",
-    "version": "2.2.0",
-    "hash": "sha256-3zGsOkU/9QrXI96cREJfIni38IazRVNpcS3nqvWFJL4="
-  },
   {
     "pname": "Microsoft.AspNetCore.DataProtection.Abstractions",
     "version": "8.0.11",
