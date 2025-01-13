From: "coonce" <coonce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jellyseerr: revert to original config directory (/var/lib/jellyseerr)
Date: Mon, 13 Jan 2025 19:39:24 +0000
Message-ID: <373533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373533
X-GitHub-Login: coonce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent change moved default config directory to `/var/lib/jellyseerr/config`. This sets it back to `/var/lib/jellyseerr`.

fixes #372423

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373533
base-commit: c554c15ff1e19c05e59a91c818783182b23b6571
