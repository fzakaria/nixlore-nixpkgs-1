From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixops_unstablePlugins.nixops-libvirtd: mark as broken
Date: Sat, 01 Jun 2024 20:07:25 +0000
Message-ID: <316503.patch.1b2cbbbfecbc@nixpkgs.nixlore.dev>
In-Reply-To: <316503@nixpkgs.nixlore.dev>
References: <316503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316503/commits/1b2cbbbfecbc2f901cd299d27870627d88e1435b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d8f13e18c460a7d199dd4725a16c61bff95124d)
---
 .../networking/cluster/nixops/plugins/nixops-libvirtd.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/nixops/plugins/nixops-libvirtd.nix b/pkgs/applications/networking/cluster/nixops/plugins/nixops-libvirtd.nix
index 4fec552e528c..a315a7e2ae9b 100644
--- a/pkgs/applications/networking/cluster/nixops/plugins/nixops-libvirtd.nix
+++ b/pkgs/applications/networking/cluster/nixops/plugins/nixops-libvirtd.nix
@@ -48,5 +48,6 @@ buildPythonPackage {
     homepage = "https://github.com/nix-community/nixops-libvirtd";
     license = licenses.lgpl3Only;
     maintainers = with maintainers; [ aminechikhaoui ];
+    broken = true; # never built on Hydra
   };
 }
