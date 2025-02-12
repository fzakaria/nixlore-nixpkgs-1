From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/66] nixos/glusterfs: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:00 +0000
Message-ID: <381524.patch.321324898d5e@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/321324898d5eb70b23355cff8a3074c46bbedee2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/glusterfs.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
index 87a979f79a87..cd0ce42bba63 100644
--- a/nixos/modules/services/network-filesystems/glusterfs.nix
+++ b/nixos/modules/services/network-filesystems/glusterfs.nix
@@ -59,8 +59,8 @@ in
 
           You may want to turn it off to reduce the attack surface for DDoS reflection attacks.
 
-          See https://davelozier.com/glusterfs-and-rpcbind-portmap-ddos-reflection-attacks/
-          and https://bugzilla.redhat.com/show_bug.cgi?id=1426842 for details.
+          See <https://davelozier.com/glusterfs-and-rpcbind-portmap-ddos-reflection-attacks/>
+          and <https://bugzilla.redhat.com/show_bug.cgi?id=1426842> for details.
         '';
         default = true;
       };
@@ -123,7 +123,7 @@ in
           Enabling this will create a file {file}`/var/lib/glusterd/secure-access`.
           Disabling will delete this file again.
 
-          See also: https://gluster.readthedocs.io/en/latest/Administrator%20Guide/SSL/
+          See also: <https://gluster.readthedocs.io/en/latest/Administrator%20Guide/SSL/>
         '';
         default = null;
         type = lib.types.nullOr (
