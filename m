From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/postgresql: doc review
Date: Tue, 17 Jun 2025 10:30:36 +0000
Message-ID: <417499.patch.7af24ae02033@nixpkgs.nixlore.dev>
In-Reply-To: <417499@nixpkgs.nixlore.dev>
References: <417499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417499/commits/7af24ae0203386ad557a3435f38c0eda533bc8a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
(cherry picked from commit 2a6405fb153fab2718a77ad07160e400c6bd8748)
---
 nixos/modules/services/databases/postgresql.md | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index c07db1e00576..a83918efc7cc 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -22,11 +22,9 @@ To enable PostgreSQL, add the following to your {file}`configuration.nix`:
 }
 ```
 
-The default PostgreSQL version is approximately the latest major version available on the NixOS release
-matching your [`system.stateVersion`](#opt-system.stateVersion).
+The default PostgreSQL version is approximately the latest major version available on the NixOS release matching your [`system.stateVersion`](#opt-system.stateVersion).
 This is because PostgreSQL upgrades require a manual migration process (see below).
-Hence, upgrades must happen by setting [`services.postgresql.package`](#opt-services.postgresql.package)
-explicitly.
+Hence, upgrades must happen by setting [`services.postgresql.package`](#opt-services.postgresql.package) explicitly.
 
 <!--
 After running {command}`nixos-rebuild`, you can verify
