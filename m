From: "Hyphastorm" <Hyphastorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/72] Bump softprops/action-gh-release from 1 to 2 (#51)
Date: Tue, 01 Apr 2025 12:37:26 +0000
Message-ID: <395161.patch.b9a6372063ed@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/b9a6372063ed5360a3837eab525e36969cd087f6
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [softprops/action-gh-release](https://github.com/softprops/action-gh-release) from 1 to 2.
- [Release notes](https://github.com/softprops/action-gh-release/releases)
- [Changelog](https://github.com/softprops/action-gh-release/blob/master/CHANGELOG.md)
- [Commits](https://github.com/softprops/action-gh-release/compare/v1...v2)

---
updated-dependencies:
- dependency-name: softprops/action-gh-release
  dependency-type: direct:production
  update-type: version-update:semver-major
...

Signed-off-by: dependabot[bot] <support@github.com>
Co-authored-by: dependabot[bot] <49699333+dependabot[bot]@users.noreply.github.com>
---
 .github/workflows/build.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index c5be81f3b55c..132bd358c849 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -146,7 +146,7 @@ jobs:
         if: github.event_name == 'push' && startsWith(github.ref, 'refs/tags/') && matrix.platform != 'windows-latest'
 
       - name: Release
-        uses: softprops/action-gh-release@v1
+        uses: softprops/action-gh-release@v2
         if: github.event_name == 'push' && startsWith(github.ref, 'refs/tags/')
         with:
           files: wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
