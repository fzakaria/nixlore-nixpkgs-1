From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .git-blame-ignore-revs: add nixos/movim
Date: Thu, 06 Mar 2025 16:21:42 +0000
Message-ID: <387633.patch.b70ba4b58ea0@nixpkgs.nixlore.dev>
In-Reply-To: <387633@nixpkgs.nixlore.dev>
References: <387633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387633/commits/b70ba4b58ea0bead6a38220159be915c222d0b37
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 8724f5d5c3a7..2bf64b3a1986 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -235,3 +235,6 @@ ef85e0daa092c9eae0d32c7ce16b889728a5fbc0
 d89ad6c70e0e89aaae75e9f886878ea4e103965a
 e0fe216f4912dd88a021d12a44155fd2cfeb31c8
 80d5b411f6397d5c3e755a0635d95742f76f3c75
+
+# nixos/movim: format with nixfmt-rfc-style
+43c1654cae47cbf987cb63758c06245fa95c1e3b
