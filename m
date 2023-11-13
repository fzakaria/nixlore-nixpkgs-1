From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/forgejo/docs: header ids
Date: Mon, 13 Nov 2023 17:07:35 +0000
Message-ID: <267248.patch.bed13bcc15ab@nixpkgs.nixlore.dev>
In-Reply-To: <267248@nixpkgs.nixlore.dev>
References: <267248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267248/commits/bed13bcc15abd0d6df7a4a103d64ac5d20b30b0f
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/forgejo.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/forgejo.md b/nixos/modules/services/misc/forgejo.md
index eb76618bccde..366fbd008aee 100644
--- a/nixos/modules/services/misc/forgejo.md
+++ b/nixos/modules/services/misc/forgejo.md
@@ -16,7 +16,7 @@ The method of choice for running forgejo used to be with the
 gitea - drop-in method is expected to continue working for the time
 being.
 
-### for default options
+### for default options {#module-forgejo-migration-gitea-default}
 
 for PostgreSQL, adapt accordingly on other DBs
 
@@ -34,7 +34,7 @@ chown -R forgejo:forgejo /var/lib/forgejo
 systemctl restart forgejo
 ```
 
-### impersonating gitea
+### impersonating gitea {#module-forgejo-migration-gitea-impersonate}
 
 Alternatively, instead of renaming the database, the state folder and
 changing the user, the forgejo module can be set up to directly work
