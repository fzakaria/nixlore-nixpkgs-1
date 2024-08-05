From: "bl0v3" <bl0v3@bl0v3.mailme.at.bl0v3_followed_by_dot_and_com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers/scripts/bootstrap-files: Add s390x to CROSS_TARGETS
Date: Mon, 05 Aug 2024 11:36:40 +0000
Message-ID: <332462.patch.313fc26d22d3@nixpkgs.nixlore.dev>
In-Reply-To: <332462@nixpkgs.nixlore.dev>
References: <332462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332462/commits/313fc26d22d34e0dfb9c0922b3a687d03452199f
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/bootstrap-files/refresh-tarballs.bash | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/bootstrap-files/refresh-tarballs.bash b/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
index eb4aa1667cd7..87731089a9dd 100755
--- a/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
+++ b/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
@@ -95,6 +95,7 @@ CROSS_TARGETS=(
     powerpc64-unknown-linux-gnuabielfv2
     powerpc64le-unknown-linux-gnu
     riscv64-unknown-linux-gnu
+    s390x-unknown-linux-gnu
     x86_64-unknown-freebsd
 )
 
