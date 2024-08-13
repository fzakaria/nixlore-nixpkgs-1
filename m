From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] GitHub supports only Ubuntu 22.04 for hosted actions runners
Date: Tue, 13 Aug 2024 06:39:17 +0000
Message-ID: <334319.patch.6748d952c128@nixpkgs.nixlore.dev>
In-Reply-To: <334319@nixpkgs.nixlore.dev>
References: <334319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334319/commits/6748d952c1282b98c711bb71b2b27e10bbb90227
X-GitHub-Login: dowdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/nix-checks.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/nix-checks.yml b/.github/workflows/nix-checks.yml
index 1b288f6cb5f3..085b50d0ea64 100644
--- a/.github/workflows/nix-checks.yml
+++ b/.github/workflows/nix-checks.yml
@@ -10,7 +10,7 @@ on:
 jobs:
   build:
     name: Build Nix targets
-    runs-on: ubuntu-24.04
+    runs-on: ubuntu-22.04
     steps:
       - name: Git checkout
         uses: actions/checkout@v3
