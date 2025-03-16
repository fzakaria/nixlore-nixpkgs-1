From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabtap: 1.43 -> 99.9.9
Date: Sun, 16 Mar 2025 02:20:00 +0000
Message-ID: <390278.patch.acd1cd2661e4@nixpkgs.nixlore.dev>
In-Reply-To: <390278@nixpkgs.nixlore.dev>
References: <390278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390278/commits/acd1cd2661e4c0014ddb57d1fb2e1ce5ca7111c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabtap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rabtap/package.nix b/pkgs/by-name/ra/rabtap/package.nix
index 91b312e2bedc..fcb7920d6f36 100644
--- a/pkgs/by-name/ra/rabtap/package.nix
+++ b/pkgs/by-name/ra/rabtap/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "rabtap";
-  version = "1.43";
+  version = "99.9.9";
 
   src = fetchFromGitHub {
     owner = "jandelgado";
     repo = "rabtap";
     rev = "v${version}";
-    sha256 = "sha256-OUpDk6nfVbz/KP7vZeZV2JfbCzh/KcuxG015/uxYuEI=";
+    sha256 = "sha256-KAtIEtJdDLBXb3dHUgA7I97z2p99HjB+NYyUyOgoTnw=";
   };
 
-  vendorHash = "sha256-V7AkqmEbwuW2Ni9b00Zd22ugk9ScGWf5wauHcQwG7b0=";
+  vendorHash = "sha256-Yi4vH3UMOE//p3H9iCR5RY3SjjR0mu2sBRx8WK57Dq8=";
 
   meta = with lib; {
     description = "RabbitMQ wire tap and swiss army knife";
