From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] lldap: use upstream PR to fix 1.80 build
Date: Thu, 08 Aug 2024 01:25:07 +0000
Message-ID: <333125.patch.b157f0e33494@nixpkgs.nixlore.dev>
In-Reply-To: <333125@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125/commits/b157f0e33494ce9f44e0fb77e592f785b03d15b5
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ldap/lldap/Cargo.lock          | 5305 ++++++++++++++++++
 pkgs/servers/ldap/lldap/Cargo.original.lock | 5280 ------------------
 pkgs/servers/ldap/lldap/Cargo.updated.lock  | 5528 -------------------
 pkgs/servers/ldap/lldap/default.nix         |   39 +-
 4 files changed, 5320 insertions(+), 10832 deletions(-)
 create mode 100644 pkgs/servers/ldap/lldap/Cargo.lock
 delete mode 100644 pkgs/servers/ldap/lldap/Cargo.original.lock
 delete mode 100644 pkgs/servers/ldap/lldap/Cargo.updated.lock

[nixlore: this patch is 408316 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/ldap/lldap/Cargo.lock b/pkgs/servers/ldap/lldap/Cargo.lock
diff --git a/pkgs/servers/ldap/lldap/Cargo.original.lock b/pkgs/servers/ldap/lldap/Cargo.original.lock
diff --git a/pkgs/servers/ldap/lldap/Cargo.updated.lock b/pkgs/servers/ldap/lldap/Cargo.updated.lock
diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b157f0e33494ce9f44e0fb77e592f785b03d15b5.patch
