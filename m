From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/scx: add new schedulers
Date: Sun, 08 Dec 2024 18:34:05 +0000
Message-ID: <363322.patch.901bfe3b1f42@nixpkgs.nixlore.dev>
In-Reply-To: <363322@nixpkgs.nixlore.dev>
References: <363322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363322/commits/901bfe3b1f428be2624fb8a9c502cfc4ea57ac83
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b4aacf5ab5ad39e6874cf8cb9b4a99d38c7cd694)
---
 nixos/modules/services/scheduling/scx.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
index aec7fc647ac5..7f92587f75e1 100644
--- a/nixos/modules/services/scheduling/scx.nix
+++ b/nixos/modules/services/scheduling/scx.nix
@@ -40,15 +40,18 @@ in
       type = lib.types.enum [
         "scx_bpfland"
         "scx_central"
+        "scx_flash"
         "scx_flatcg"
         "scx_lavd"
         "scx_layered"
+        "scx_mitosis"
         "scx_nest"
         "scx_pair"
         "scx_qmap"
         "scx_rlfifo"
         "scx_rustland"
         "scx_rusty"
+        "scx_sdt"
         "scx_simple"
         "scx_userland"
       ];
