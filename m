From: "tcmal" <me@aria.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] akkoma(admin-fe): unstable-2023-02-11 -> unstable-2024-04-27
Date: Tue, 30 Apr 2024 19:18:16 +0000
Message-ID: <308075.patch.9d0ca6940c39@nixpkgs.nixlore.dev>
In-Reply-To: <308075@nixpkgs.nixlore.dev>
References: <308075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308075/commits/9d0ca6940c39bdcbaa639e268a161933fae66621
X-GitHub-Login: tcmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/akkoma/admin-fe/default.nix |    20 +-
 pkgs/servers/akkoma/admin-fe/deps.patch  |    46 -
 pkgs/servers/akkoma/admin-fe/yarn.lock   | 12493 ---------------------
 3 files changed, 9 insertions(+), 12550 deletions(-)
 delete mode 100644 pkgs/servers/akkoma/admin-fe/deps.patch
 delete mode 100644 pkgs/servers/akkoma/admin-fe/yarn.lock

[nixlore: this patch is 583691 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/akkoma/admin-fe/default.nix b/pkgs/servers/akkoma/admin-fe/default.nix
diff --git a/pkgs/servers/akkoma/admin-fe/deps.patch b/pkgs/servers/akkoma/admin-fe/deps.patch
diff --git a/pkgs/servers/akkoma/admin-fe/yarn.lock b/pkgs/servers/akkoma/admin-fe/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/9d0ca6940c39bdcbaa639e268a161933fae66621.patch
