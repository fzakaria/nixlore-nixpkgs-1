From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnomeExtensions: auto-update
Date: Sun, 26 May 2024 16:55:36 +0000
Message-ID: <314893.patch.f177c2d46fde@nixpkgs.nixlore.dev>
In-Reply-To: <314893@nixpkgs.nixlore.dev>
References: <314893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314893/commits/f177c2d46fdec2acc0ceb2ea7f590c0609e93107
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/extensions.json | 270 +++++++++++-------
 1 file changed, 168 insertions(+), 102 deletions(-)

[nixlore: this patch is 476302 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/f177c2d46fdec2acc0ceb2ea7f590c0609e93107.patch
