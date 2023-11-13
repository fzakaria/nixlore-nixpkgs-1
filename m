From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/forgejo/docs: note about migration (non-)requirement
Date: Mon, 13 Nov 2023 17:07:34 +0000
Message-ID: <267248.patch.f8453863f906@nixpkgs.nixlore.dev>
In-Reply-To: <267248@nixpkgs.nixlore.dev>
References: <267248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267248/commits/f8453863f906e18ec29b3488f92ade157a7e66dd
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/forgejo.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/forgejo.md b/nixos/modules/services/misc/forgejo.md
index c6c7e6fcbf4d..eb76618bccde 100644
--- a/nixos/modules/services/misc/forgejo.md
+++ b/nixos/modules/services/misc/forgejo.md
@@ -12,6 +12,10 @@ The method of choice for running forgejo used to be with the
 `services.gitea` module. For migrating such a setup to the
 `services.forgejo` module:
 
+**NOTE:** migration is not strictly necessary at this point, since the
+gitea - drop-in method is expected to continue working for the time
+being.
+
 ### for default options
 
 for PostgreSQL, adapt accordingly on other DBs
