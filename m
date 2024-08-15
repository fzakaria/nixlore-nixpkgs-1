From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/54] postgresql_14: 14.12 -> 14.13
Date: Thu, 15 Aug 2024 06:50:01 +0000
Message-ID: <334794.patch.2a2776df9a40@nixpkgs.nixlore.dev>
In-Reply-To: <334794@nixpkgs.nixlore.dev>
References: <334794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334794/commits/2a2776df9a40547bd740b0b2208583c5067875e5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.postgresql.org/support/security/CVE-2024-7348/
Fixes CVE-2024-7348

(cherry picked from commit 592b5577edf1545e59e8fba7f9785a0fcc8e99c1)
---
 pkgs/servers/sql/postgresql/14.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
index 1b4827bcb732..91341a3bd1f7 100644
--- a/pkgs/servers/sql/postgresql/14.nix
+++ b/pkgs/servers/sql/postgresql/14.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "14.12";
-  hash = "sha256-YRjQj53cwb2Dzyt8x007WDvc7C835iRaisADuPqoCSM=";
+  version = "14.13";
+  hash = "sha256-Wao8S0lasmqexp860KAijFHw/m+s82NN+tTRGX1hOlY=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/disable-test-collate.icu.utf8.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
