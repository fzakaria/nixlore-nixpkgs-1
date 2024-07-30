From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synapse-admin: reuse yarn.lock from src
Date: Tue, 30 Jul 2024 20:56:56 +0000
Message-ID: <331160.patch.98772dab4526@nixpkgs.nixlore.dev>
In-Reply-To: <331160@nixpkgs.nixlore.dev>
References: <331160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331160/commits/98772dab45269a92760532fb9e30c2bedfb12a45
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/synapse-admin/default.nix |    3 +-
 pkgs/tools/admin/synapse-admin/yarn.lock   | 6624 --------------------
 2 files changed, 1 insertion(+), 6626 deletions(-)
 delete mode 100644 pkgs/tools/admin/synapse-admin/yarn.lock

[nixlore: this patch is 324009 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/synapse-admin/default.nix b/pkgs/tools/admin/synapse-admin/default.nix
diff --git a/pkgs/tools/admin/synapse-admin/yarn.lock b/pkgs/tools/admin/synapse-admin/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/98772dab45269a92760532fb9e30c2bedfb12a45.patch
