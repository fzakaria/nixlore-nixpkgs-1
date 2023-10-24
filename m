From: "Samuel Martineau" <samuel@smartineau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/virtualisation/nixos-containers: fix spacing in option description
Date: Tue, 24 Oct 2023 20:08:11 +0000
Message-ID: <263222.patch.e03065c38877@nixpkgs.nixlore.dev>
In-Reply-To: <263222@nixpkgs.nixlore.dev>
References: <263222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263222/commits/e03065c38877796e8dccad52cacd57b89055acca
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index aa85665af695..be4067042a59 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -539,7 +539,7 @@ in
               default = [];
               example = [ "CAP_NET_ADMIN" "CAP_MKNOD" ];
               description = lib.mdDoc ''
-                Grant additional capabilities to the container.  See the
+                Grant additional capabilities to the container. See the
                 capabilities(7) and systemd-nspawn(1) man pages for more
                 information.
               '';
