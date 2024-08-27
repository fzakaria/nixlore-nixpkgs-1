From: "h3ndrik" <hendrik+dev@xd0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changedetection-io: add python dependency elementpath
Date: Tue, 27 Aug 2024 19:04:02 +0000
Message-ID: <337769.patch.8f082113a8b8@nixpkgs.nixlore.dev>
In-Reply-To: <337769@nixpkgs.nixlore.dev>
References: <337769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337769/commits/8f082113a8b8f1301c2313614cd0c4a36042e970
X-GitHub-Login: h3ndrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for xPath matching
---
 pkgs/servers/web-apps/changedetection-io/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/changedetection-io/default.nix b/pkgs/servers/web-apps/changedetection-io/default.nix
index 55d27b196362..3ddc34fd95a3 100644
--- a/pkgs/servers/web-apps/changedetection-io/default.nix
+++ b/pkgs/servers/web-apps/changedetection-io/default.nix
@@ -33,6 +33,7 @@ python3.pkgs.buildPythonApplication rec {
     chardet
     cryptography
     dnspython
+    elementpath
     eventlet
     feedgen
     flask
