From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/{renovate, libvirtd}: fix typo
Date: Fri, 14 Mar 2025 17:41:49 +0000
Message-ID: <389876.patch.f39ec08da1ca@nixpkgs.nixlore.dev>
In-Reply-To: <389876@nixpkgs.nixlore.dev>
References: <389876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389876/commits/f39ec08da1cacace4e64343acf05e8da28617eee
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/renovate.nix  | 2 +-
 nixos/modules/virtualisation/libvirtd.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/renovate.nix b/nixos/modules/services/misc/renovate.nix
index 5d968dc41a68..503aed8fdb91 100644
--- a/nixos/modules/services/misc/renovate.nix
+++ b/nixos/modules/services/misc/renovate.nix
@@ -69,7 +69,7 @@ in
     validateSettings = mkOption {
       type = types.bool;
       default = true;
-      description = "Weither to run renovate's config validator on the built configuration.";
+      description = "Whether to run renovate's config validator on the built configuration.";
     };
     settings = mkOption {
       type = json.type;
diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 0852111437b4..a7ceecb452c0 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -363,7 +363,7 @@ in
       type = types.bool;
       default = true;
       description = ''
-        Weither to configure OpenSSH to use the [SSH Proxy](https://libvirt.org/ssh-proxy.html).
+        Whether to configure OpenSSH to use the [SSH Proxy](https://libvirt.org/ssh-proxy.html).
       '';
     };
   };
