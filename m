From: "Adam Pyle" <adam@pyle.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tvheadend: fix whitespace
Date: Sun, 07 Apr 2024 10:02:26 +0000
Message-ID: <302304.patch.c15c581b5fbf@nixpkgs.nixlore.dev>
In-Reply-To: <302304@nixpkgs.nixlore.dev>
References: <302304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302304/commits/c15c581b5fbf166b71436276428568e92c226834
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tvheadend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tvheadend.nix b/nixos/modules/services/networking/tvheadend.nix
index 8259cdac9e57..e13e39989b31 100644
--- a/nixos/modules/services/networking/tvheadend.nix
+++ b/nixos/modules/services/networking/tvheadend.nix
@@ -103,7 +103,7 @@ in {
           "--http_port ${toString cfg.httpPort} " +
           # Specify alternative htsp port
           "--htsp_port ${toString cfg.htspPort} " +
-          # Fork and run as daemon 
+          # Fork and run as daemon
           "-f " +
           # First run.
           "-C " +
