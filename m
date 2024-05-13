From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Mon, 13 May 2024 21:51:40 +0000
Message-ID: <311480.patch.48a52a281c50@nixpkgs.nixlore.dev>
In-Reply-To: <311480@nixpkgs.nixlore.dev>
References: <311480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311480/commits/48a52a281c5051801d49f35d7f0a92af06a5adca
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/extensions.json | 497 +++++++++++-------
 1 file changed, 298 insertions(+), 199 deletions(-)

[nixlore: this patch is 824707 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/48a52a281c5051801d49f35d7f0a92af06a5adca.patch
