From: "StrongSand94191" <79473173+StrongSand94191@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update unreproducible_package.md
Date: Fri, 27 Dec 2024 06:04:25 +0000
Message-ID: <368493.patch.60d5327ab763@nixpkgs.nixlore.dev>
In-Reply-To: <368493@nixpkgs.nixlore.dev>
References: <368493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368493/commits/60d5327ab763678c6cee349bac7ce996cf325b20
X-GitHub-Login: StrongSand94191
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/ISSUE_TEMPLATE/unreproducible_package.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/ISSUE_TEMPLATE/unreproducible_package.md b/.github/ISSUE_TEMPLATE/unreproducible_package.md
index 83b672be31b3..1379b21fc329 100644
--- a/.github/ISSUE_TEMPLATE/unreproducible_package.md
+++ b/.github/ISSUE_TEMPLATE/unreproducible_package.md
@@ -31,7 +31,7 @@ Fixing bit-by-bit reproducibility also has additional advantages, such as
 avoiding hard-to-reproduce bugs, making content-addressed storage more effective
 and reducing rebuilds in such systems.
 
-## Steps To Reproduce
+## Steps to reproduce
 
 In the following steps, replace `<package>` with the canonical name of the
 package.
