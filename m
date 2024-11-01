From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions: auto-update
Date: Fri, 01 Nov 2024 06:44:34 +0000
Message-ID: <352798.patch.f3f4455df939@nixpkgs.nixlore.dev>
In-Reply-To: <352798@nixpkgs.nixlore.dev>
References: <352798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352798/commits/f3f4455df939ff3075555a033387b3524314cea6
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/extensions.json | 942 +++++++++++-------
 1 file changed, 578 insertions(+), 364 deletions(-)

[nixlore: this patch is 1319540 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/f3f4455df939ff3075555a033387b3524314cea6.patch
