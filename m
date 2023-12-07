From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schildichat-web: add knownVulnerabilities
Date: Thu, 07 Dec 2023 20:38:20 +0000
Message-ID: <272757.patch.1c1f5d3aeaa5@nixpkgs.nixlore.dev>
In-Reply-To: <272757@nixpkgs.nixlore.dev>
References: <272757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272757/commits/1c1f5d3aeaa592f622d9a10418b449fc89a862d5
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/schildichat/schildichat-web.nix           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/schildichat/schildichat-web.nix b/pkgs/applications/networking/instant-messengers/schildichat/schildichat-web.nix
index 1cba6c62a765..eaf574285ddc 100644
--- a/pkgs/applications/networking/instant-messengers/schildichat/schildichat-web.nix
+++ b/pkgs/applications/networking/instant-messengers/schildichat/schildichat-web.nix
@@ -109,5 +109,6 @@ in stdenv.mkDerivation rec {
     maintainers = teams.matrix.members ++ (with maintainers; [ kloenk yuka ]);
     license = licenses.asl20;
     platforms = platforms.all;
+    knownVulnerabilities = [ "CVE-2023-37259" ];
   };
 }
