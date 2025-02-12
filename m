From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/66] nixos/longview: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:56 +0000
Message-ID: <381524.patch.86aea015410f@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/86aea015410fef6e27a97838d70f70f104e0dbe2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/longview.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/longview.nix b/nixos/modules/services/monitoring/longview.nix
index 6123b2ccbaed..b4a690a7f1d3 100644
--- a/nixos/modules/services/monitoring/longview.nix
+++ b/nixos/modules/services/monitoring/longview.nix
@@ -30,7 +30,7 @@ in
         example = "01234567-89AB-CDEF-0123456789ABCDEF";
         description = ''
           Longview API key. To get this, look in Longview settings which
-          are found at https://manager.linode.com/longview/.
+          are found at <https://manager.linode.com/longview/>.
 
           Warning: this secret is stored in the world-readable Nix store!
           Use {option}`apiKeyFile` instead.
@@ -44,7 +44,7 @@ in
         description = ''
           A file containing the Longview API key.
           To get this, look in Longview settings which
-          are found at https://manager.linode.com/longview/.
+          are found at <https://manager.linode.com/longview/>.
 
           {option}`apiKeyFile` takes precedence over {option}`apiKey`.
         '';
