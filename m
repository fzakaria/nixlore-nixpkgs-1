From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] OWNERS: placeholder init
Date: Mon, 28 Oct 2024 19:50:52 +0000
Message-ID: <351967.patch.2211c1011f29@nixpkgs.nixlore.dev>
In-Reply-To: <351967@nixpkgs.nixlore.dev>
References: <351967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351967/commits/2211c1011f29566746ecec0f6c9916908d4fafec
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93dcd42f2b208390491099ec5db481e31a47097e)
---
 .github/CODEOWNERS |  1 +
 .github/OWNERS     | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 .github/OWNERS

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index cbf7ecbb3385..862d9caf894a 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -15,6 +15,7 @@
 /.github/workflows @NixOS/Security @Mic92 @zowoq
 /.github/workflows/check-nix-format.yml @infinisil
 /.github/workflows/codeowners.yml @infinisil
+/.github/OWNERS @infinisil
 /ci @infinisil
 
 # Develompent support
diff --git a/.github/OWNERS b/.github/OWNERS
new file mode 100644
index 000000000000..94f0ef5b6934
--- /dev/null
+++ b/.github/OWNERS
@@ -0,0 +1,19 @@
+#
+# Currently unused! Use CODEOWNERS for now, see workflows/codeowners.yml
+#
+####################
+#
+# This file is used to describe who owns what in this repository.
+# Users/teams will get review requests for PRs that change their files.
+#
+# This file does not replace `meta.maintainers`
+# but is instead used for other things than derivations and modules,
+# like documentation, package sets, and other assets.
+#
+# This file uses the same syntax as the natively supported CODEOWNERS file,
+# see https://help.github.com/articles/about-codeowners/ for documentation.
+# However it comes with some notable differences:
+# - There is no need for user/team listed here to have write access.
+# - No reviews will be requested for PRs that target the wrong base branch.
+#
+# Processing of this file is implemented in workflows/codeowners.yml
