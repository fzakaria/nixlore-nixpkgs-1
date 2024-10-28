From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/radicale: fix links to documentation
Date: Mon, 28 Oct 2024 18:56:42 +0000
Message-ID: <351958.patch.32d516c84d8a@nixpkgs.nixlore.dev>
In-Reply-To: <351958@nixpkgs.nixlore.dev>
References: <351958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351958/commits/32d516c84d8a1bd6ef64b8e836ca70f01d410efc
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/radicale.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
index 62a242e88c9b..7037e6817803 100644
--- a/nixos/modules/services/networking/radicale.nix
+++ b/nixos/modules/services/networking/radicale.nix
@@ -52,7 +52,7 @@ in {
       default = { };
       description = ''
         Configuration for Radicale. See
-        <https://radicale.org/3.0.html#documentation/configuration>.
+        <https://radicale.org/v3.html#configuration>.
         This option is mutually exclusive with {option}`config`.
       '';
       example = literalExpression ''
@@ -74,7 +74,7 @@ in {
       type = format.type;
       description = ''
         Configuration for Radicale's rights file. See
-        <https://radicale.org/3.0.html#documentation/authentication-and-rights>.
+        <https://radicale.org/v3.html#authentication-and-rights>.
         This option only works in conjunction with {option}`settings`.
         Setting this will also set {option}`settings.rights.type` and
         {option}`settings.rights.file` to appropriate values.
