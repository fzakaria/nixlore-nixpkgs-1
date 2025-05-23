From: "Gwenn Le Bihan" <hey@ewen.works>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] do->make
Date: Fri, 23 May 2025 20:05:07 +0000
Message-ID: <410292.patch.2d63d31929c8@nixpkgs.nixlore.dev>
In-Reply-To: <410292@nixpkgs.nixlore.dev>
References: <410292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410292/commits/2d63d31929c8676e4b5607f02bea766a770f0acf
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index 04d565fd7f49..2759b0aa7dc1 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -41,7 +41,7 @@ In order to do so, add yourself to the
 package's `meta.maintainers` list, and send a PR with the changes.
 
 If you're adding yourself as a maintainer as part of another PR (in which
-you become a maintainer of a package, for example), do your change to
+you become a maintainer of a package, for example), make your change to
 `maintainer-list.nix` in a separate commit.
 
 ### How to lose maintainer status
