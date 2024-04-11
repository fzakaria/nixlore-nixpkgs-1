From: "Bryce Berger" <bryce.z.berger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame: fix incorrect hash
Date: Thu, 11 Apr 2024 23:46:39 +0000
Message-ID: <303494.patch.59453c0c55fb@nixpkgs.nixlore.dev>
In-Reply-To: <303494@nixpkgs.nixlore.dev>
References: <303494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303494/commits/59453c0c55fbecd6c8b2947cd96d0607f91ad984
X-GitHub-Login: bryceberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/retroarch/hashes.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/retroarch/hashes.json b/pkgs/applications/emulators/retroarch/hashes.json
index 45feaa5a4d5f..bb4d07358ae8 100644
--- a/pkgs/applications/emulators/retroarch/hashes.json
+++ b/pkgs/applications/emulators/retroarch/hashes.json
@@ -409,7 +409,7 @@
             "owner": "libretro",
             "repo": "mame",
             "rev": "3aa1ff0d6c087ac35530572d09bc42a2591ff78f",
-            "hash": "sha256-pSBaheo3R5Oxn3nAG8AqodaRtYDIcmT4QVIzLjefa3c="
+            "hash": "sha256-78e+3RSOIIblFMD8ivPw0b3SZyDXe8u0pQiRVwr1NFY="
         },
         "version": "unstable-2024-04-05"
     },
