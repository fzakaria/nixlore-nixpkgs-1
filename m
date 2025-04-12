From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/mautrix-signal: drop maintainer niklaskorz, add alyaeanyx
Date: Sat, 12 Apr 2025 15:20:09 +0000
Message-ID: <398166.patch.b2cf6e402c72@nixpkgs.nixlore.dev>
In-Reply-To: <398166@nixpkgs.nixlore.dev>
References: <398166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398166/commits/b2cf6e402c72db228a30423e67d03cad1d94539d
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix-signal.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
index 9977011e0035..4695d7c7423c 100644
--- a/nixos/modules/services/matrix/mautrix-signal.nix
+++ b/nixos/modules/services/matrix/mautrix-signal.nix
@@ -268,7 +268,7 @@ in
     buildDocsInSandbox = false;
     doc = ./mautrix-signal.md;
     maintainers = with lib.maintainers; [
-      niklaskorz
+      alyaeanyx
       frederictobiasc
     ];
   };
