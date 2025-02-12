From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/66] nixos/outline: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:30 +0000
Message-ID: <381524.patch.d6c97afa8412@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/d6c97afa8412181b6484914da6b703c871d3b7e9
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/outline.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
index 78ebc71eb206..801af166b0ff 100644
--- a/nixos/modules/services/web-apps/outline.nix
+++ b/nixos/modules/services/web-apps/outline.nix
@@ -212,7 +212,7 @@ in
     slackAuthentication = lib.mkOption {
       description = ''
         To configure Slack auth, you'll need to create an Application at
-        https://api.slack.com/apps
+        <https://api.slack.com/apps>
 
         When configuring the Client ID, add a redirect URL under "OAuth & Permissions"
         to `https://[publicUrl]/auth/slack.callback`.
@@ -237,7 +237,7 @@ in
     googleAuthentication = lib.mkOption {
       description = ''
         To configure Google auth, you'll need to create an OAuth Client ID at
-        https://console.cloud.google.com/apis/credentials
+        <https://console.cloud.google.com/apis/credentials>
 
         When configuring the Client ID, add an Authorized redirect URI to
         `https://[publicUrl]/auth/google.callback`.
@@ -428,7 +428,7 @@ in
       description = ''
         For a complete Slack integration with search and posting to channels
         this configuration is also needed. See here for details:
-        https://wiki.generaloutline.com/share/be25efd1-b3ef-4450-b8e5-c4a4fc11e02a
+        <https://wiki.generaloutline.com/share/be25efd1-b3ef-4450-b8e5-c4a4fc11e02a>
       '';
       default = null;
       type = lib.types.nullOr (
