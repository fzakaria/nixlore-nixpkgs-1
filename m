From: "Michael Schneider" <michael.schneider@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc/manual/development/writing-documentation.xml: fix build command
Date: Thu, 19 Oct 2023 11:29:07 +0000
Message-ID: <262044.patch.37760f8bc8a1@nixpkgs.nixlore.dev>
In-Reply-To: <262044@nixpkgs.nixlore.dev>
References: <262044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262044/commits/37760f8bc8a119d4db51e389731a2bc01493754c
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/writing-documentation.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/writing-documentation.chapter.md b/nixos/doc/manual/development/writing-documentation.chapter.md
index 8d504dfb0b0a..8cb6823d0985 100644
--- a/nixos/doc/manual/development/writing-documentation.chapter.md
+++ b/nixos/doc/manual/development/writing-documentation.chapter.md
@@ -16,7 +16,7 @@ You can quickly validate your edits with `make`:
 ```ShellSession
 $ cd /path/to/nixpkgs/nixos/doc/manual
 $ nix-shell
-nix-shell$ make
+nix-shell$ devmode
 ```
 
 Once you are done making modifications to the manual, it's important to
