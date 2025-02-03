From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/stdenv: delete a confusing sentence for writableTmpDirAsHomeHook
Date: Mon, 03 Feb 2025 14:12:48 +0000
Message-ID: <379105.patch.9dde0e79a2b7@nixpkgs.nixlore.dev>
In-Reply-To: <379105@nixpkgs.nixlore.dev>
References: <379105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379105/commits/9dde0e79a2b74ad49f920ae043aba5f25e3f9542
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index d9264b6e7052..32d4e5d2e511 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1394,8 +1394,7 @@ hook, as they might introduce unexpected behavior in some specific cases.
 This setup hook ensures that the directory specified by the `HOME` environment
 variable is writable. If it is not, the hook assigns `HOME` to a writable
 directory (in `.home` in `$NIX_BUILD_TOP`). This adjustment is necessary for
-certain packages that require write access to a home directory. This hook can
-be added to any phase.
+certain packages that require write access to a home directory.
 
 By setting `HOME` to a writable directory, this setup hook prevents failures in
 packages that attempt to write to the home directory.
