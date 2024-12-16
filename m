From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc/interoperability: add OpenXR doc
Date: Mon, 16 Dec 2024 15:58:39 +0000
Message-ID: <365640.patch.e3681cb5f3c5@nixpkgs.nixlore.dev>
In-Reply-To: <365640@nixpkgs.nixlore.dev>
References: <365640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365640/commits/e3681cb5f3c515350b3521a5ab94e878f7bf284a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 504c876ec6e152569049838ad6d738e1d00deee3)
---
 doc/interoperability/openxr.md | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 doc/interoperability/openxr.md

diff --git a/doc/interoperability/openxr.md b/doc/interoperability/openxr.md
new file mode 100644
index 000000000000..186b06d38c03
--- /dev/null
+++ b/doc/interoperability/openxr.md
@@ -0,0 +1,5 @@
+# OpenXR in NixOS
+
+OpenXR is a standard for eXtended Reality (XR) applications and drivers (providers).
+
+OpenXR runtime providers must ensure that the library path of the runtime's shared library can be loaded by Nix applications. If your OpenXR runtime provider runs in an FHSEnv, this means you may have to use `auto-patchelf` to link dependencies to the Nix store.
