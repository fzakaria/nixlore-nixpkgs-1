From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Tue, 25 Feb 2025 22:30:24 +0000
Message-ID: <385110.patch.5f5283898981@nixpkgs.nixlore.dev>
In-Reply-To: <385110@nixpkgs.nixlore.dev>
References: <385110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385110/commits/5f5283898981176f73a1ce6f00a3215aa779bcf3
X-GitHub-Login: richiejp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redis-dump-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redis-dump-go/package.nix b/pkgs/by-name/re/redis-dump-go/package.nix
index 9ca8d2243a31..5992b639d86f 100644
--- a/pkgs/by-name/re/redis-dump-go/package.nix
+++ b/pkgs/by-name/re/redis-dump-go/package.nix
@@ -9,8 +9,6 @@ buildGoModule rec {
   pname = "redis-dump-go";
   version = "0.8.2";
 
-  vendorHash = null;
-
   src = fetchFromGitHub {
     owner = "yannh";
     repo = "redis-dump-go";
@@ -18,6 +16,8 @@ buildGoModule rec {
     hash = "sha256-+5iYigtMQvd6D90mpKyMa7ZKm2UDtCG91uFZ7dURBT4=";
   };
 
+  vendorHash = null;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
