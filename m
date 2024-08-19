From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Mon, 19 Aug 2024 13:48:57 +0000
Message-ID: <335820.patch.b072c7df2afa@nixpkgs.nixlore.dev>
In-Reply-To: <335820@nixpkgs.nixlore.dev>
References: <335820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335820/commits/b072c7df2afaa73ad099e2588d73a0c035aae690
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/extensions.json | 931 ++++++++++--------
 1 file changed, 536 insertions(+), 395 deletions(-)

[nixlore: this patch is 1468689 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/b072c7df2afaa73ad099e2588d73a0c035aae690.patch
