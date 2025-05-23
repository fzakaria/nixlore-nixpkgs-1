From: "Gwenn Le Bihan" <hey@ewen.works>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] fix github.dev being whacky
Date: Fri, 23 May 2025 20:05:01 +0000
Message-ID: <410292.patch.2f46884a9f1f@nixpkgs.nixlore.dev>
In-Reply-To: <410292@nixpkgs.nixlore.dev>
References: <410292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410292/commits/2f46884a9f1fe327109bb9ab6ffd5d326f5ac466
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/README.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index 132d6c72050a..de685ef2fba7 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -38,7 +38,7 @@ maintainer. Commit access to the Nixpkgs repository is not required for that.
 
 In order to do so, add yourself to the
 [`maintainer-list.nix`](./maintainer-list.nix), and then to the desired
-package's `meta.maintainers` list, and send a PR with the changes. 
+package's `meta.maintainers` list, and send a PR with the changes.
 
 If you're adding yourself as a maintainer as part of another PR (in which you become a maintainer of a package, for example), do your change to `maintainer-list.nix` in a separate commit.
 
@@ -227,4 +227,4 @@ is documented in the announcement of each release schedule.
 >   merged, as we don't have enough time to collect user feedback and avoid
 >   possible breakage. However, it should be accepted if the current behavior
 >   is
->   considered broken and is fixed by the PR.
+>   considered broken and is fixed by the PR.
\ No newline at end of file
