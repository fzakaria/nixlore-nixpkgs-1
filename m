From: "eleanor-k" <me@eleanorkelley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/k3b: fix typo in description
Date: Mon, 02 Dec 2024 01:36:53 +0000
Message-ID: <360934.patch.3da1e116437c@nixpkgs.nixlore.dev>
In-Reply-To: <360934@nixpkgs.nixlore.dev>
References: <360934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360934/commits/3da1e116437c3bf39d35bf9b209344136db86435
X-GitHub-Login: eleanor-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/k3b.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/k3b.nix b/nixos/modules/programs/k3b.nix
index 3e9435d3dc60..4bd3edf8d734 100644
--- a/nixos/modules/programs/k3b.nix
+++ b/nixos/modules/programs/k3b.nix
@@ -12,7 +12,7 @@
         Additionally to installing `k3b` enabling this will
         add `setuid` wrappers in `/run/wrappers/bin`
         for both `cdrdao` and `cdrecord`. On first
-        run you must manually configure the path of `cdrdae` and
+        run you must manually configure the path of `cdrdao` and
         `cdrecord` to correspond to the appropriate paths under
         `/run/wrappers/bin` in the "Setup External Programs" menu.
       '';
