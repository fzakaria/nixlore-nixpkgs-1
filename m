From: "Gwenn Le Bihan" <gwenn.lebihan7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] docs: clarify "add yourself to the maintainer list"
Date: Fri, 23 May 2025 20:05:04 +0000
Message-ID: <410292.patch.44018e75b487@nixpkgs.nixlore.dev>
In-Reply-To: <410292@nixpkgs.nixlore.dev>
References: <410292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410292/commits/44018e75b4870342591cef7fd4c762ebdfaf39b0
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 60bd22047a3d..40d64d1b3d6c 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -113,7 +113,7 @@ Now that this is out of the way. To add a package to Nixpkgs:
 
    - Add yourself as the maintainer of the package.
 
-      - If this is your first time contributing (welcome!), [add yourself as a maintainer](../maintainers/README.md#how-to-become-a-maintainer) in a separate commit
+      - If this is your first time contributing (welcome!), [add yourself to the maintainers list](../maintainers/README.md#how-to-become-a-maintainer) in a separate commit
 
    - All other [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes are optional, but it’s still a good idea to provide at least the `description`, `homepage` and [`license`](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license).
 
