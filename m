From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: remove primeos from the llvm team
Date: Thu, 28 Dec 2023 16:29:35 +0000
Message-ID: <277365.patch.0405268fe099@nixpkgs.nixlore.dev>
In-Reply-To: <277365@nixpkgs.nixlore.dev>
References: <277365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277365/commits/0405268fe099f00943b1739d2ae42d9b1a2671ed
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually long overdue... :o I only maintained LLVM for a while
because it became necessary to add new versions more quickly for
updating Chromium. LLVM was pretty unmaintained at that time and I'm
super glad that it's in very good hands now (thanks y'all!) :)
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6bf83c6907d0..35aba906cffe 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -524,7 +524,6 @@ with lib.maintainers; {
       dtzWill
       ericson2314
       lovek323
-      primeos
       qyliss
       raitobezarius
       rrbutani
