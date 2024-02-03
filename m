From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: init at unstable-2024-02-03
Date: Sat, 03 Feb 2024 19:03:59 +0000
Message-ID: <286129.patch.f86ac9b06a28@nixpkgs.nixlore.dev>
In-Reply-To: <286129@nixpkgs.nixlore.dev>
References: <286129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286129/commits/f86ac9b06a2820b88444d5109afa6ec5b38b5217
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a second package to ensure people can still use the old one
which is built from a stable tag. The old 1.2.3 version uses a flutter
that is too old which is why it was dropped from nixpkgs.
---
 pkgs/by-name/ru/rustdesk-flutter/Cargo.lock   | 7939 +++++++++++++++++
 pkgs/by-name/ru/rustdesk-flutter/package.nix  |  214 +
 .../ru/rustdesk-flutter/pubspec.lock.json     | 2020 +++++
 3 files changed, 10173 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter/Cargo.lock
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter/package.nix
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json

[nixlore: this patch is 273842 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ru/rustdesk-flutter/Cargo.lock b/pkgs/by-name/ru/rustdesk-flutter/Cargo.lock
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
diff --git a/pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json b/pkgs/by-name/ru/rustdesk-flutter/pubspec.lock.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/f86ac9b06a2820b88444d5109afa6ec5b38b5217.patch
