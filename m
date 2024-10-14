From: "naillizard" <1164234+naillizard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certbot-dns-azure: init at 2.5.0
Date: Mon, 14 Oct 2024 10:03:15 +0000
Message-ID: <348497.patch.e2cd4cbcefd5@nixpkgs.nixlore.dev>
In-Reply-To: <348497@nixpkgs.nixlore.dev>
References: <348497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348497/commits/e2cd4cbcefd5b4374aaaa327a9de88960ea5689b
X-GitHub-Login: naillizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding azure dns since it's currently not available from nixpkgs.

certbot-dns-azure: include with certbot-full installation

certbot-dns-azure: format code with nixfmt

certbot-dns-azure: format with nixfmt -s

certbot-dns-azure: resolve conflicts
---
 .../certbot-dns-azure/default.nix             |   51 +
 pkgs/top-level/all-packages.nix               | 9365 +++++++++--------
 pkgs/top-level/python-packages.nix            | 2709 ++---
 3 files changed, 6560 insertions(+), 5565 deletions(-)
 create mode 100644 pkgs/development/python-modules/certbot-dns-azure/default.nix

[nixlore: this patch is 835715 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/certbot-dns-azure/default.nix b/pkgs/development/python-modules/certbot-dns-azure/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e2cd4cbcefd5b4374aaaa327a9de88960ea5689b.patch
