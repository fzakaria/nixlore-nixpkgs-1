From: "lon" <114724657+longregen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] invidious: fix typo on option name
Date: Thu, 04 Jan 2024 02:24:48 +0000
Message-ID: <278617.patch.b7f86985cd39@nixpkgs.nixlore.dev>
In-Reply-To: <278617@nixpkgs.nixlore.dev>
References: <278617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278617/commits/b7f86985cd3942b4946c91c9dbe5dce74f96180b
X-GitHub-Login: longregen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/invidious.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 32158f9575be..9d13f11c7681 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -155,7 +155,7 @@ let
           to  work, the username used to connect to PostgreSQL must match the database name, that is
           services.invidious.settings.db.user must match services.invidious.settings.db.dbname.
           This is the default since NixOS 24.05. For older systems, it is normally safe to manually set
-          services.invidious.database.user to "invidious" as the new user will be created with permissions
+          services.invidious.db.user to "invidious" as the new user will be created with permissions
           for the existing database. `REASSIGN OWNED BY kemal TO invidious;` may also be needed.
         '';
       }
