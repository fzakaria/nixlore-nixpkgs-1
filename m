From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gerrit: Add Felix Singer as maintainer
Date: Mon, 19 May 2025 02:28:03 +0000
Message-ID: <408576.patch.f14efb6fa211@nixpkgs.nixlore.dev>
In-Reply-To: <408576@nixpkgs.nixlore.dev>
References: <408576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408576/commits/f14efb6fa211d4a8773534ab7ae3e84e723685cd
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm already a maintainer of the Gerrit package and I've done various
work on the Gerrit module. So it makes sense to be a maintainer there as
well.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/gerrit.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index d7d19ad84c05..2fc4c349b58c 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -261,6 +261,7 @@ in
   meta.maintainers = with lib.maintainers; [
     edef
     zimbatm
+    felixsinger
   ];
   # uses attributes of the linked package
   meta.buildDocsInSandbox = false;
