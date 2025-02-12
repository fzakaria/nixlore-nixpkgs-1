From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/66] nixos/zitadel: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:37 +0000
Message-ID: <381524.patch.407896ae6544@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/407896ae65447cd0cef046a691d716fef16fe2c9
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/zitadel.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/zitadel.nix b/nixos/modules/services/web-apps/zitadel.nix
index 2ddd0a52dc9c..c097d36d9039 100644
--- a/nixos/modules/services/web-apps/zitadel.nix
+++ b/nixos/modules/services/web-apps/zitadel.nix
@@ -136,7 +136,7 @@ in
         '';
         description = ''
           Contents of the runtime configuration file. See
-          https://zitadel.com/docs/self-hosting/manage/configure for more
+          <https://zitadel.com/docs/self-hosting/manage/configure> for more
           details.
         '';
       };
@@ -168,7 +168,7 @@ in
         '';
         description = ''
           Contents of the database initialization config file. See
-          https://zitadel.com/docs/self-hosting/manage/configure for more
+          <https://zitadel.com/docs/self-hosting/manage/configure> for more
           details.
         '';
       };
