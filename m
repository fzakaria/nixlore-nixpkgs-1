From: "Nobody_alias_N" <165517462+Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openarena: build fix
Date: Thu, 16 Jan 2025 10:55:19 +0000
Message-ID: <374277.patch.d7db7d2b8631@nixpkgs.nixlore.dev>
In-Reply-To: <374277@nixpkgs.nixlore.dev>
References: <374277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374277/commits/d7db7d2b86319a40e766dcfd8e3d825643561c36
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openarena/Makefile.local | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openarena/Makefile.local b/pkgs/by-name/op/openarena/Makefile.local
index 2055770f14b2..00e9efa42756 100644
--- a/pkgs/by-name/op/openarena/Makefile.local
+++ b/pkgs/by-name/op/openarena/Makefile.local
@@ -1,5 +1,5 @@
 BUILD_CLIENT=1
-BUILD_RENDERER_OPENGL2=1
+BUILD_RENDERER_OPENGL2=0
 BUILD_SERVER=1
 USE_CURL_DLOPEN=0
 USE_FREETYPE=1
