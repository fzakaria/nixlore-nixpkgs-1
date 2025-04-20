From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] glibc: disable strictflexarrays3 hardening flag
Date: Sun, 20 Apr 2025 22:25:12 +0000
Message-ID: <400408.patch.e7faa8bad7bc@nixpkgs.nixlore.dev>
In-Reply-To: <400408@nixpkgs.nixlore.dev>
References: <400408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408/commits/e7faa8bad7bcaa9b74fe79e886cea7bc8d5cb5ae
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index d165cb8fff62..f4d49d8ec533 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -64,6 +64,7 @@ in
       "fortify"
       "pie"
       "stackprotector"
+      "strictflexarrays3"
     ];
 
     env = (previousAttrs.env or { }) // {
