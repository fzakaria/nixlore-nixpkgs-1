From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litestream: add CVE-2024-41254 to knownVulnerabilities
Date: Sat, 31 Aug 2024 10:13:18 +0000
Message-ID: <338592.patch.06f99fb537ac@nixpkgs.nixlore.dev>
In-Reply-To: <338592@nixpkgs.nixlore.dev>
References: <338592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338592/commits/06f99fb537accd088238b01287c5531d6b81feae
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0875d0ce1c778f344cd2377a5337a45385d6ffa0)
---
 pkgs/development/tools/database/litestream/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/database/litestream/default.nix b/pkgs/development/tools/database/litestream/default.nix
index fa47959a333c..976bc77e544e 100644
--- a/pkgs/development/tools/database/litestream/default.nix
+++ b/pkgs/development/tools/database/litestream/default.nix
@@ -27,5 +27,6 @@ buildGoModule rec {
     license = licenses.asl20;
     homepage = "https://litestream.io/";
     maintainers = with maintainers; [ fbrs ];
+    knownVulnerabilities = [ "CVE-2024-41254" ];
   };
 }
