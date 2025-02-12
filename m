From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/66] nixos/mastodon: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:26 +0000
Message-ID: <381524.patch.47e40a13b616@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/47e40a13b616bd1f47af426b2d667fdd161ae36a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index a3a2bbd1eca6..532202497e73 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -652,7 +652,7 @@ in {
           description = ''
             Automatically remove remote media attachments and preview cards older than the configured amount of days.
 
-            Recommended in https://docs.joinmastodon.org/admin/setup/.
+            Recommended in <https://docs.joinmastodon.org/admin/setup/>.
           '';
         };
 
