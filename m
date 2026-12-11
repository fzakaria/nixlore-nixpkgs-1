From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] httpx: 1.13.0 -> 1.13.1
Date: Fri, 11 Dec 2026 15:52:58 +0000
Message-ID: <600860.patch.54cc186bff5d@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/54cc186bff5d731afd3c897fcba32c17f93cce7f
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/httpx/package.nix b/pkgs/by-name/ht/httpx/package.nix
index 79c3a55cd973..005ddcea00a5 100644
--- a/pkgs/by-name/ht/httpx/package.nix
+++ b/pkgs/by-name/ht/httpx/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "httpx";
-  version = "1.13.0";
+  version = "1.13.1";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "projectdiscovery";
     repo = "httpx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RIenjO9XQh8+MSYsH/mL9jPyKirlhOR7qoodV+G7Al8=";
+    hash = "sha256-r+2FfLsEDLLNq9g3QnxuYJmJC8faM1mZFb69gFxAFas=";
   };
 
-  vendorHash = "sha256-jzqNVJHL+trijF7hJphDGsz/Zi4q17Mr8+Jt7ofXGt0=";
+  vendorHash = "sha256-XMfEuJULKRSIHx/Tlze+K96K5TY+7zLIezjsB/kHsEE=";
 
   subPackages = [ "cmd/httpx" ];
 
