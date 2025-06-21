From: "NilaTheDragon" <nilathedragon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnomeExtensions: auto-update
Date: Sat, 21 Jun 2025 12:53:25 +0000
Message-ID: <418734.patch.bd5833da9fb9@nixpkgs.nixlore.dev>
In-Reply-To: <418734@nixpkgs.nixlore.dev>
References: <418734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418734/commits/bd5833da9fb9bfa23540d9b0e0ef3094590d303d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66f1e430c189d89bf8b04a96813b069833533f9e)
---
 .../desktops/gnome/extensions/extensions.json | 777 +++++++++++-------
 1 file changed, 462 insertions(+), 315 deletions(-)

[nixlore: this patch is 982070 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/bd5833da9fb9bfa23540d9b0e0ef3094590d303d.patch
