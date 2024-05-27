From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git-blame-ignore-revs: add reformatting revision
Date: Mon, 27 May 2024 14:29:33 +0000
Message-ID: <315100.patch.d1e799c84bbe@nixpkgs.nixlore.dev>
In-Reply-To: <315100@nixpkgs.nixlore.dev>
References: <315100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315100/commits/d1e799c84bbe4120a3e4cd1df3522a7c28c398be
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index f079fba5eaac..140d11d5456e 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -121,3 +121,6 @@ c759efa5e7f825913f9a69ef20f025f50f56dc4d
 
 # python3Packages: format with nixfmt
 59b1aef59071cae6e87859dc65de973d2cc595c0
+
+# kernel/common-config: reflow equality signs for the debug section
+4c03d1c99fc75fccdd95cc7bbd77399a5bd63ace
