From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] lldap: rust 1.80 compatibility
Date: Thu, 08 Aug 2024 01:25:05 +0000
Message-ID: <333125.patch.34a82384073a@nixpkgs.nixlore.dev>
In-Reply-To: <333125@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125/commits/34a82384073adbf8fcd8ca5bf409a2328d878817
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-parameterize-frontend-location.patch |   64 +
 pkgs/servers/ldap/lldap/Cargo.lock            | 5276 ----------------
 pkgs/servers/ldap/lldap/Cargo.original.lock   | 5280 ++++++++++++++++
 pkgs/servers/ldap/lldap/Cargo.updated.lock    | 5528 +++++++++++++++++
 pkgs/servers/ldap/lldap/default.nix           |   39 +-
 .../ldap/lldap/static-frontend-path.patch     |   43 -
 6 files changed, 10901 insertions(+), 5329 deletions(-)
 create mode 100644 pkgs/servers/ldap/lldap/0001-parameterize-frontend-location.patch
 delete mode 100644 pkgs/servers/ldap/lldap/Cargo.lock
 create mode 100644 pkgs/servers/ldap/lldap/Cargo.original.lock
 create mode 100644 pkgs/servers/ldap/lldap/Cargo.updated.lock
 delete mode 100644 pkgs/servers/ldap/lldap/static-frontend-path.patch

[nixlore: this patch is 413419 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/ldap/lldap/0001-parameterize-frontend-location.patch b/pkgs/servers/ldap/lldap/0001-parameterize-frontend-location.patch
diff --git a/pkgs/servers/ldap/lldap/Cargo.lock b/pkgs/servers/ldap/lldap/Cargo.lock
diff --git a/pkgs/servers/ldap/lldap/Cargo.original.lock b/pkgs/servers/ldap/lldap/Cargo.original.lock
diff --git a/pkgs/servers/ldap/lldap/Cargo.updated.lock b/pkgs/servers/ldap/lldap/Cargo.updated.lock
diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
diff --git a/pkgs/servers/ldap/lldap/static-frontend-path.patch b/pkgs/servers/ldap/lldap/static-frontend-path.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/34a82384073adbf8fcd8ca5bf409a2328d878817.patch
