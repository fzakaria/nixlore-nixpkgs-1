From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Convert to Nix
Date: Mon, 04 Dec 2023 13:17:56 +0000
Message-ID: <272033.patch.c510ed9904a9@nixpkgs.nixlore.dev>
In-Reply-To: <272033@nixpkgs.nixlore.dev>
References: <272033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272033/commits/c510ed9904a9c38c1450fe3888214418926eb28b
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/grafana/plugins/default.nix    |    34 +-
 .../monitoring/grafana/plugins/plugins.json   | 19715 ++++++++++++++++
 .../monitoring/grafana/plugins/plugins.nix    |  2187 --
 .../grafana/plugins/update-grafana-plugins.sh |    32 +-
 4 files changed, 19747 insertions(+), 2221 deletions(-)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/plugins.json
 delete mode 100644 pkgs/servers/monitoring/grafana/plugins/plugins.nix

[nixlore: this patch is 738219 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/grafana/plugins/default.nix b/pkgs/servers/monitoring/grafana/plugins/default.nix
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.json b/pkgs/servers/monitoring/grafana/plugins/plugins.json
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugins.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugins.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/c510ed9904a9c38c1450fe3888214418926eb28b.patch
