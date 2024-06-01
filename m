From: "gaykitty" <126119280+gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] startgazer: 1.1.0 -> 1.1.1
Date: Sat, 01 Jun 2024 00:43:56 +0000
Message-ID: <316298.patch.df9d44803a6c@nixpkgs.nixlore.dev>
In-Reply-To: <316298@nixpkgs.nixlore.dev>
References: <316298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316298/commits/df9d44803a6c9974ab0d1afb7e2099fc0f4ff73e
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gemini/stargazer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/gemini/stargazer/default.nix b/pkgs/servers/gemini/stargazer/default.nix
index 5d346ec15a0c..e40205a2cb57 100644
--- a/pkgs/servers/gemini/stargazer/default.nix
+++ b/pkgs/servers/gemini/stargazer/default.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "stargazer";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromSourcehut {
     owner = "~zethra";
     repo = "stargazer";
     rev = version;
-    hash = "sha256-c0gKvVaMiUOGHlPmtaW6it8J9MusQY7BA/5F9I3ysMc=";
+    hash = "sha256-uCBMUUL2n2Ej3KaKO6nISHhfSHTqFtHoPEznPzGotmk=";
   };
 
-  cargoHash = "sha256-8VrEZZNSFLAjUagsiRApvjiXusBHLLn1O/+QKtQY4wg=";
+  cargoHash = "sha256-t2BAcvkIkmXnCyvg1kQZYW2vwtARVGrmD77Uxyf6Spo=";
 
   doCheck = false; # Uses external testing framework that requires network
 
