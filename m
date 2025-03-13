From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.22.1447 -> 0.22.1595
Date: Thu, 13 Mar 2025 15:43:29 +0000
Message-ID: <389537.patch.d2cc3e8c5d5f@nixpkgs.nixlore.dev>
In-Reply-To: <389537@nixpkgs.nixlore.dev>
References: <389537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389537/commits/d2cc3e8c5d5f797838d53c067d98a96bb791594d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 30106423949b..7dca174bb880 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -11,13 +11,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.22.1447";
+  version = "0.22.1595";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha512-spmMAfyNZ0/RR1GExMnQCUL+ocr1Oj/NtEFc6lYmHoVkh/xMRn1QUh5ranKdsUGP5a7H3jq749MnA7w3ZrE2jA==";
+    hash = "sha512-sDx8OzZg51fMC3UA99CNm3pyyEc/T5prFGuYyB8v2A4lZhFCmEJXDGO12AnStPuWuxjTPgIif4kG9PKN5OFEqQ==";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
