From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openjfx24: manually add org.eclipse.swt.gtk.linux.aarch64 dependency
Date: Tue, 08 Apr 2025 15:12:20 +0000
Message-ID: <397129.patch.e527d1863017@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129/commits/e527d18630173a7c54af821b2fe9ed315bd938e0
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjfx/24/deps.json | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openjfx/24/deps.json b/pkgs/by-name/op/openjfx/24/deps.json
index f70206d4a9f7..55263fae58fe 100644
--- a/pkgs/by-name/op/openjfx/24/deps.json
+++ b/pkgs/by-name/op/openjfx/24/deps.json
@@ -4,6 +4,9 @@
  "https://download.eclipse.org": {
   "eclipse/updates/4.30/R-4.30-202312010110/plugins/org.eclipse.swt.gtk.linux.x86_64_3.124.200.v20231113-1355": {
    "jar": "sha256-Q048o4oWnZ9Y33AxXiSxbxEeayfbWOf1HoxtoLS4SIs="
+  },
+  "eclipse/updates/4.30/R-4.30-202312010110/plugins/org.eclipse.swt.gtk.linux.aarch64_3.124.200.v20231113-1355": {
+   "jar": "sha256-j98ySq5bTxFHbDJKzWMZP+kfUqekWU1jYUJNDyNg9js="
   }
  },
  "https://github.com": {
