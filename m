From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docuseal: init 2.1.7
Date: Sat, 11 Nov 2023 16:12:37 +0000
Message-ID: <266880.patch.c70a1e268dc2@nixpkgs.nixlore.dev>
In-Reply-To: <266880@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880/commits/c70a1e268dc250d2596e24d3a282b10f8fca65d1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jasi <normalc@posteo.net>
---
 .../manual/release-notes/rl-2511.section.md   |    2 +
 pkgs/by-name/do/docuseal/Gemfile              |   77 +
 pkgs/by-name/do/docuseal/Gemfile.lock         |  660 ++
 pkgs/by-name/do/docuseal/gemset.nix           | 3169 ++++++++
 pkgs/by-name/do/docuseal/package.nix          |  134 +
 pkgs/by-name/do/docuseal/update.sh            |   46 +
 pkgs/by-name/do/docuseal/yarn.lock            | 6605 +++++++++++++++++
 7 files changed, 10693 insertions(+)
 create mode 100644 pkgs/by-name/do/docuseal/Gemfile
 create mode 100644 pkgs/by-name/do/docuseal/Gemfile.lock
 create mode 100644 pkgs/by-name/do/docuseal/gemset.nix
 create mode 100644 pkgs/by-name/do/docuseal/package.nix
 create mode 100755 pkgs/by-name/do/docuseal/update.sh
 create mode 100644 pkgs/by-name/do/docuseal/yarn.lock

[nixlore: this patch is 421474 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
diff --git a/pkgs/by-name/do/docuseal/Gemfile b/pkgs/by-name/do/docuseal/Gemfile
diff --git a/pkgs/by-name/do/docuseal/Gemfile.lock b/pkgs/by-name/do/docuseal/Gemfile.lock
diff --git a/pkgs/by-name/do/docuseal/gemset.nix b/pkgs/by-name/do/docuseal/gemset.nix
diff --git a/pkgs/by-name/do/docuseal/package.nix b/pkgs/by-name/do/docuseal/package.nix
diff --git a/pkgs/by-name/do/docuseal/update.sh b/pkgs/by-name/do/docuseal/update.sh
diff --git a/pkgs/by-name/do/docuseal/yarn.lock b/pkgs/by-name/do/docuseal/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/c70a1e268dc250d2596e24d3a282b10f8fca65d1.patch
