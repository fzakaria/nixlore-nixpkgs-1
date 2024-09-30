From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doggo: 1.0.4 -> 1.0.5
Date: Mon, 30 Sep 2024 10:19:11 +0000
Message-ID: <345481.patch.88c017a5f17c@nixpkgs.nixlore.dev>
In-Reply-To: <345481@nixpkgs.nixlore.dev>
References: <345481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345481/commits/88c017a5f17c105c8380d63808e2d2d8b133c73b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/mr-karan/doggo/releases/tag/v1.0.5
---
 pkgs/by-name/do/doggo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/doggo/package.nix b/pkgs/by-name/do/doggo/package.nix
index cf8c3ae36228..08f65a5a40c8 100644
--- a/pkgs/by-name/do/doggo/package.nix
+++ b/pkgs/by-name/do/doggo/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "doggo";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "mr-karan";
     repo = "doggo";
     rev = "v${version}";
-    hash = "sha256-SD/BcJxoc5Oi8+nAs+CWBEcbgtaohykNlZ14jJvEWew=";
+    hash = "sha256-SbTwVvE699MCgfUXifnJ1oMNN8TdLg8P03Xx5hrQxF8=";
   };
 
-  vendorHash = "sha256-JIc6/G1hMf8+oIe4OMc+b0th5MCgi5Mwp3AxW4OD1lg=";
+  vendorHash = "sha256-44gBPMr6gKaRaq7W69K7OBTVXvsz9pSEL1eOKYd4fT8=";
   nativeBuildInputs = [ installShellFiles ];
   subPackages = [ "cmd/doggo" ];
 
@@ -43,6 +43,6 @@ buildGoModule rec {
       It outputs information in a neat concise manner and supports protocols like DoH, DoT, DoQ, and DNSCrypt as well
     '';
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ georgesalkhouri ];
+    maintainers = with maintainers; [ georgesalkhouri ma27 ];
   };
 }
