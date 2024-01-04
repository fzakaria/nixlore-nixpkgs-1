From: "lon" <114724657+longregen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] actually it's settings.db
Date: Thu, 04 Jan 2024 02:24:49 +0000
Message-ID: <278617.patch.9c7356ac63e7@nixpkgs.nixlore.dev>
In-Reply-To: <278617@nixpkgs.nixlore.dev>
References: <278617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278617/commits/9c7356ac63e7d3543f97cee9db0cf8b3483a3e0e
X-GitHub-Login: longregen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/invidious.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 9d13f11c7681..aa70dcc04280 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -155,8 +155,9 @@ let
           to  work, the username used to connect to PostgreSQL must match the database name, that is
           services.invidious.settings.db.user must match services.invidious.settings.db.dbname.
           This is the default since NixOS 24.05. For older systems, it is normally safe to manually set
-          services.invidious.db.user to "invidious" as the new user will be created with permissions
-          for the existing database. `REASSIGN OWNED BY kemal TO invidious;` may also be needed.
+          services.invidious.settings.db.user to "invidious" as the new user will be created with
+          permissions for the existing database. `REASSIGN OWNED BY kemal TO invidious;` may also be
+          needed.
         '';
       }
     ];
