From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Fri, 19 Jan 2024 21:16:48 +0000
Message-ID: <282143.patch.8073cc6d1a25@nixpkgs.nixlore.dev>
In-Reply-To: <282143@nixpkgs.nixlore.dev>
References: <282143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282143/commits/8073cc6d1a254f41acb63ee77d1a875d17679e79
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/extensions.json | 251 +++++++++++-------
 1 file changed, 156 insertions(+), 95 deletions(-)

[nixlore: this patch is 408775 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/8073cc6d1a254f41acb63ee77d1a875d17679e79.patch
