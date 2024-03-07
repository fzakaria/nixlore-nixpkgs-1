From: "nat-418" <93013864+nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/tools/networking/knock/package.nix
Date: Thu, 07 Mar 2024 22:36:29 +0000
Message-ID: <294140.patch.87cc7dc3e018@nixpkgs.nixlore.dev>
In-Reply-To: <294140@nixpkgs.nixlore.dev>
References: <294140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294140/commits/87cc7dc3e018476f2ec790b392b2f764d66c1578
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/tools/networking/knock/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/knock/package.nix b/pkgs/tools/networking/knock/package.nix
index b9c83873bc14..b9879859722a 100644
--- a/pkgs/tools/networking/knock/package.nix
+++ b/pkgs/tools/networking/knock/package.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "nat-418";
     repo ="knock";
-    rev = "a3749685381cae178bb5836c67645e0fce7aa1d0";
+    rev = "refs/tags/v${version}";
     hash = "sha256-VXrWphfBDGDNsz4iuUdwwd46oqnmhJ9i3TtzMqHoSJk=";
   };
 
