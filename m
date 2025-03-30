From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qdigidoc: 4.6.0 -> 4.7.0
Date: Sun, 30 Mar 2025 20:31:44 +0000
Message-ID: <394725.patch.3bb042496802@nixpkgs.nixlore.dev>
In-Reply-To: <394725@nixpkgs.nixlore.dev>
References: <394725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394725/commits/3bb04249680205e966a0f9fb71c9e49c4c9dae02
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates qdigidoc to the latest version, and switches from vendoring
a (outdated) patch from Fedora to passing in the files directly.

Instead of copying them at well-known locations, we set CONFIG_URL and
TSL_URL directly.

This now also includes introductions on how to refresh them.

(cherry picked from commit ec015518a5de15f42174430d67d254cd8186e759)
---
 .editorconfig                                 |     5 +
 pkgs/tools/security/qdigidoc/default.nix      |    29 +-
 pkgs/tools/security/qdigidoc/sandbox.patch    | 11123 ----------------
 .../security/qdigidoc/vendor/config.json      |   120 +
 .../tools/security/qdigidoc/vendor/config.pub |     8 +
 .../tools/security/qdigidoc/vendor/config.rsa |     5 +
 .../security/qdigidoc/vendor/eu-lotl.xml      |  2204 +++
 7 files changed, 2356 insertions(+), 11138 deletions(-)
 delete mode 100644 pkgs/tools/security/qdigidoc/sandbox.patch
 create mode 100644 pkgs/tools/security/qdigidoc/vendor/config.json
 create mode 100644 pkgs/tools/security/qdigidoc/vendor/config.pub
 create mode 100644 pkgs/tools/security/qdigidoc/vendor/config.rsa
 create mode 100644 pkgs/tools/security/qdigidoc/vendor/eu-lotl.xml

[nixlore: this patch is 2449144 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/.editorconfig b/.editorconfig
diff --git a/pkgs/tools/security/qdigidoc/default.nix b/pkgs/tools/security/qdigidoc/default.nix
diff --git a/pkgs/tools/security/qdigidoc/sandbox.patch b/pkgs/tools/security/qdigidoc/sandbox.patch
diff --git a/pkgs/tools/security/qdigidoc/vendor/config.json b/pkgs/tools/security/qdigidoc/vendor/config.json
diff --git a/pkgs/tools/security/qdigidoc/vendor/config.pub b/pkgs/tools/security/qdigidoc/vendor/config.pub
diff --git a/pkgs/tools/security/qdigidoc/vendor/config.rsa b/pkgs/tools/security/qdigidoc/vendor/config.rsa
diff --git a/pkgs/tools/security/qdigidoc/vendor/eu-lotl.xml b/pkgs/tools/security/qdigidoc/vendor/eu-lotl.xml

The whole patch: https://github.com/NixOS/nixpkgs/commit/3bb04249680205e966a0f9fb71c9e49c4c9dae02.patch
