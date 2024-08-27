From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litestream: add CVE-2024-41254 to knownVulnerabilities
Date: Tue, 27 Aug 2024 20:59:44 +0000
Message-ID: <337800.patch.0875d0ce1c77@nixpkgs.nixlore.dev>
In-Reply-To: <337800@nixpkgs.nixlore.dev>
References: <337800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337800/commits/0875d0ce1c778f344cd2377a5337a45385d6ffa0
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/litestream/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/database/litestream/default.nix b/pkgs/development/tools/database/litestream/default.nix
index 15c287114750..b09b0168b0aa 100644
--- a/pkgs/development/tools/database/litestream/default.nix
+++ b/pkgs/development/tools/database/litestream/default.nix
@@ -30,5 +30,6 @@ buildGoModule rec {
     license = licenses.asl20;
     homepage = "https://litestream.io/";
     maintainers = with maintainers; [ fbrs ];
+    knownVulnerabilities = [ "CVE-2024-41254" ];
   };
 }
