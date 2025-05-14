From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Wed, 14 May 2025 23:09:24 +0000
Message-ID: <407195.patch.856078e9847b@nixpkgs.nixlore.dev>
In-Reply-To: <407195@nixpkgs.nixlore.dev>
References: <407195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407195/commits/856078e9847ba535a77c5c74412d885fb88765e7
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/extensions.json | 257 +++++++++++-------
 1 file changed, 160 insertions(+), 97 deletions(-)

[nixlore: this patch is 332958 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/856078e9847ba535a77c5c74412d885fb88765e7.patch
