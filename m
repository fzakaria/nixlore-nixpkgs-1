From: "Yethal" <26117918+Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/virtualisation/oci-containers.nix
Date: Mon, 09 Dec 2024 13:31:01 +0000
Message-ID: <363574.patch.72505cb8b28b@nixpkgs.nixlore.dev>
In-Reply-To: <363574@nixpkgs.nixlore.dev>
References: <363574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363574/commits/72505cb8b28bb780145af966252ac9a5af8e74a2
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improved wording

Co-authored-by: Benjamin Staffin <benley@zoiks.net>
---
 nixos/modules/virtualisation/oci-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index 34ca47afc474..61593dc234ab 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -302,7 +302,7 @@ let
             Capabilities to configure for the container.
             When set to true, capability is added to the container.
             When set to false, capability is dropped from the container.
-            When null default runtime settings apply.
+            When null, default runtime settings apply.
           '';
           example = literalExpression ''
             {
