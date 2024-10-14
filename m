From: "efirestone" <efirestone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add a README explaining that Python 2 is no longer supported
Date: Mon, 14 Oct 2024 17:43:36 +0000
Message-ID: <348583.patch.822ac1cb03d4@nixpkgs.nixlore.dev>
In-Reply-To: <348583@nixpkgs.nixlore.dev>
References: <348583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348583/commits/822ac1cb03d46547163f89d3ccc2391ab9c428df
X-GitHub-Login: efirestone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python2-modules/README.md | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/development/python2-modules/README.md

diff --git a/pkgs/development/python2-modules/README.md b/pkgs/development/python2-modules/README.md
new file mode 100644
index 000000000000..2d3a7cbb2b8e
--- /dev/null
+++ b/pkgs/development/python2-modules/README.md
@@ -0,0 +1,7 @@
+# Python 2 is Not Supported
+
+Packages, applications, and services based on Python 2 are no longer supported and are being removed. If you require a Python 2 based package, you can include that package in your own local repository.
+
+Some packages may continue to be maintained for internal use by nixpkgs, but they should not be used by new public packages.
+
+For more details, see [Issue #201859](https://github.com/NixOS/nixpkgs/pull/201859).
