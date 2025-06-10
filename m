From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linux_testing: 6.15-rc7 -> 6.16-rc1
Date: Tue, 10 Jun 2025 12:22:11 +0000
Message-ID: <415556.patch.df53edb5e79b@nixpkgs.nixlore.dev>
In-Reply-To: <415556@nixpkgs.nixlore.dev>
References: <415556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415556/commits/df53edb5e79bf7dbd27edcfb4739ebab9158d1d7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f128867a4cd17832b1abc8002f2a4a9f0dcd9658)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 2837223e4330..6e0608551130 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.15-rc7",
-        "hash": "sha256:0b9149pyg4lzzxqwx6sg8nz9ca1md7aijg9nrcagrq9sypl53hxn"
+        "version": "6.16-rc1",
+        "hash": "sha256:0wi66d2wma4lfs3pbwqg7k1pavxc3wyr54yxii3mmaab81pfdx27"
     },
     "6.1": {
         "version": "6.1.141",
