From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnomeExtensions: auto-update
Date: Tue, 04 Jun 2024 14:09:35 +0000
Message-ID: <317201.patch.b338f88e760c@nixpkgs.nixlore.dev>
In-Reply-To: <317201@nixpkgs.nixlore.dev>
References: <317201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317201/commits/b338f88e760cf6b35d689ae715e2d632a34a01b2
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f177c2d46fdec2acc0ceb2ea7f590c0609e93107)
---
 .../desktops/gnome/extensions/extensions.json | 316 ++++++++++++------
 1 file changed, 210 insertions(+), 106 deletions(-)

[nixlore: this patch is 489000 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/b338f88e760cf6b35d689ae715e2d632a34a01b2.patch
