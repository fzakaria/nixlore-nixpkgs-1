From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] gnomeExtensions: auto-update
Date: Tue, 21 May 2024 22:38:47 +0000
Message-ID: <313500.patch.bd3406909dab@nixpkgs.nixlore.dev>
In-Reply-To: <313500@nixpkgs.nixlore.dev>
References: <313500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313500/commits/bd3406909dab6fc54d99c2e566b10a5b8e27075c
X-GitHub-Login: Sobte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/extensions.json | 497 +++++++++++-------
 1 file changed, 298 insertions(+), 199 deletions(-)

[nixlore: this patch is 824707 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/bd3406909dab6fc54d99c2e566b10a5b8e27075c.patch
