From: "Bestest-Coder" <techlord18@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/frp: added release notes for envFile option
Date: Sat, 03 May 2025 22:00:29 +0000
Message-ID: <404012.patch.3934d335654a@nixpkgs.nixlore.dev>
In-Reply-To: <404012@nixpkgs.nixlore.dev>
References: <404012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404012/commits/3934d335654a8bd8548822db66877bd198059f61
X-GitHub-Login: Bestest-Coder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 3ab1a6d34872..d280990c6351 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -546,6 +546,8 @@
 
 - `services.keycloak` now provides a `realmFiles` option that allows to import realms during startup. See https://www.keycloak.org/server/importExport
 
+- `services.frp` now has an `envFile` option to allow their usage for configuration
+
 - `bind.cacheNetworks` now only controls access for recursive queries, where it previously controlled access for all queries.
 
 - [`services.mongodb.enableAuth`](#opt-services.mongodb.enableAuth) now uses the newer [mongosh](https://github.com/mongodb-js/mongosh) shell instead of the legacy shell to configure the initial superuser. You can configure the mongosh package to use through the [`services.mongodb.mongoshPackage`](#opt-services.mongodb.mongoshPackage) option.
