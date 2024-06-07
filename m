From: "Pogobanane" <aenderboy@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Fri, 07 Jun 2024 09:30:10 +0000
Message-ID: <317972.patch.db32fe79bd06@nixpkgs.nixlore.dev>
In-Reply-To: <317972@nixpkgs.nixlore.dev>
References: <317972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317972/commits/db32fe79bd067d562700241a03e3125552a5fd29
X-GitHub-Login: pogoba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/extensions.json | 212 +++++++++++-------
 1 file changed, 132 insertions(+), 80 deletions(-)

[nixlore: this patch is 341187 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/db32fe79bd067d562700241a03e3125552a5fd29.patch
