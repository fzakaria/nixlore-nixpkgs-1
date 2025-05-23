From: "Gwenn Le Bihan" <gwenn.lebihan7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Update maintainers/README.md
Date: Fri, 23 May 2025 20:05:05 +0000
Message-ID: <410292.patch.4033be08ea30@nixpkgs.nixlore.dev>
In-Reply-To: <410292@nixpkgs.nixlore.dev>
References: <410292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410292/commits/4033be08ea301ed3eba255b905140729c112e397
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 maintainers/README.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index 30226a6ea1c6..04d565fd7f49 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -40,7 +40,9 @@ In order to do so, add yourself to the
 [`maintainer-list.nix`](./maintainer-list.nix), and then to the desired
 package's `meta.maintainers` list, and send a PR with the changes.
 
-If you're adding yourself as a maintainer as part of another PR (in which you become a maintainer of a package, for example), do your change to `maintainer-list.nix` in a separate commit.
+If you're adding yourself as a maintainer as part of another PR (in which
+you become a maintainer of a package, for example), do your change to
+`maintainer-list.nix` in a separate commit.
 
 ### How to lose maintainer status
 
