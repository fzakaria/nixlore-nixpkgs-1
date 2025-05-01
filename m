From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Keep the master branch clean.
Date: Thu, 01 May 2025 22:45:42 +0000
Message-ID: <403478.patch.bfe3dcb7b125@nixpkgs.nixlore.dev>
In-Reply-To: <403478@nixpkgs.nixlore.dev>
References: <403478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403478/commits/bfe3dcb7b125400d9d2772c2439498d5d5e8d64a
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 COPYING   | 20 ++++++++++++++++++++
 README.md | 26 ++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 COPYING
 create mode 100644 README.md

diff --git a/COPYING b/COPYING
new file mode 100644
index 000000000000..40eae096b709
--- /dev/null
+++ b/COPYING
@@ -0,0 +1,20 @@
+Copyright (c) 2003-2024 Eelco Dolstra and the Nixpkgs/NixOS contributors
+
+Permission is hereby granted, free of charge, to any person obtaining
+a copy of this software and associated documentation files (the
+"Software"), to deal in the Software without restriction, including
+without limitation the rights to use, copy, modify, merge, publish,
+distribute, sublicense, and/or sell copies of the Software, and to
+permit persons to whom the Software is furnished to do so, subject to
+the following conditions:
+
+The above copyright notice and this permission notice shall be
+included in all copies or substantial portions of the Software.
+
+THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
+EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
+MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
+NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE
+LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
+OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
+WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
diff --git a/README.md b/README.md
new file mode 100644
index 000000000000..bacae7b8c430
--- /dev/null
+++ b/README.md
@@ -0,0 +1,26 @@
+<p align="center">
+  <a href="https://nixos.org">
+    <picture>
+      <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/NixOS/nixos-homepage/main/public/logo/nixos-hires.png">
+      <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos-white.png">
+      <img src="https://raw.githubusercontent.com/NixOS/nixos-homepage/main/public/logo/nixos-hires.png" width="500px" alt="NixOS logo">
+    </picture>
+  </a>
+</p>
+
+# SigmaSquadron's Nixpkgs Fork
+
+Welcome! This nixpkgs fork is where I stage my public contributions to upstream [NixOS/nixpkgs](https://github.com/NixOS/nixpkgs). I'm currently working on packaging the Xen Hypervisor; check the branches for sources. Everything is targeting the master branch in upstream nixpkgs.
+
+Please avoid opening issues or PRs here; report them to upstream [NixOS/nixpkgs](https://github.com/NixOS/nixpkgs) instead. I only use GitHub for upstream contributions, so I might not see your comments to this repository.
+
+# License
+
+Nixpkgs is licensed under the [MIT License](COPYING).
+
+Note: MIT license does not apply to the packages built by Nixpkgs,
+merely to the files in this repository (the Nix expressions, build
+scripts, NixOS modules, etc.). It also might not apply to patches
+included in Nixpkgs, which may be derivative works of the packages to
+which they apply. The aforementioned artifacts are all covered by the
+licenses of the respective packages.
