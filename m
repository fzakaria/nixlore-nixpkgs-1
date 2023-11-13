From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/forgejo/docs: note about url change on migration
Date: Mon, 13 Nov 2023 17:07:33 +0000
Message-ID: <267248.patch.850a3cad7922@nixpkgs.nixlore.dev>
In-Reply-To: <267248@nixpkgs.nixlore.dev>
References: <267248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267248/commits/850a3cad79227e4774df8a1acd8689c25a94677f
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/forgejo.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/forgejo.md b/nixos/modules/services/misc/forgejo.md
index 61762073dc17..c6c7e6fcbf4d 100644
--- a/nixos/modules/services/misc/forgejo.md
+++ b/nixos/modules/services/misc/forgejo.md
@@ -16,6 +16,8 @@ The method of choice for running forgejo used to be with the
 
 for PostgreSQL, adapt accordingly on other DBs
 
+**NOTE:** this will also change git url user from `gitea@` to `forgejo@`
+
 ```sh
 systemctl stop gitea
 mv /var/lib/gitea /var/lib/forgejo
