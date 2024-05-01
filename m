From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] linux_testing: 6.9-rc3 -> 6.9-rc4
Date: Wed, 01 May 2024 16:09:30 +0000
Message-ID: <308318.patch.ded1a750f9e7@nixpkgs.nixlore.dev>
In-Reply-To: <308318@nixpkgs.nixlore.dev>
References: <308318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308318/commits/ded1a750f9e747c4bb37c9fc7be2442598b0d858
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c45b36bc45eb3fdde7164decf4ef9fd01a3e959e)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 62f7cd70cc10..f86b70eed6da 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.9-rc3",
-        "hash": "sha256:0xavyh3xg23il3bm2x6fjji3s26z05cyv1lry6h5yd7jjj3qm7cc"
+        "version": "6.9-rc4",
+        "hash": "sha256:11wpak03nv9cg00jiyfrk21p7mzka553ih2c2dxr0ridig6mj8b3"
     },
     "6.5": {
         "version": "6.5.13",
