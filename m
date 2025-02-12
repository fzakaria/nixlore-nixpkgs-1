From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/66] nixos/osquery: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:58 +0000
Message-ID: <381524.patch.6c0452aa2811@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/6c0452aa28119847351fc27af6d922b4e647e2fc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/osquery.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
index fbe6f45b9d8e..fe6c79a79fe5 100644
--- a/nixos/modules/services/monitoring/osquery.nix
+++ b/nixos/modules/services/monitoring/osquery.nix
@@ -40,7 +40,7 @@ in
       default = { };
       description = ''
         Configuration to be written to the osqueryd JSON configuration file.
-        To understand the configuration format, refer to https://osquery.readthedocs.io/en/stable/deployment/configuration/#configuration-components.
+        To understand the configuration format, refer to <https://osquery.readthedocs.io/en/stable/deployment/configuration/#configuration-components>.
       '';
       example = {
         options.utc = false;
@@ -52,7 +52,7 @@ in
       default = { };
       description = ''
         Attribute set of flag names and values to be written to the osqueryd flagfile.
-        For more information, refer to https://osquery.readthedocs.io/en/stable/installation/cli-flags.
+        For more information, refer to <https://osquery.readthedocs.io/en/stable/installation/cli-flags>.
       '';
       example = {
         config_refresh = "10";
