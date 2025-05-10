From: "Wojciech Sadowski" <37096816+WojciechSadowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changedetection-io: add missing dependency extruct
Date: Sat, 10 May 2025 11:20:20 +0000
Message-ID: <405868.patch.6df7c97a1939@nixpkgs.nixlore.dev>
In-Reply-To: <405868@nixpkgs.nixlore.dev>
References: <405868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405868/commits/6df7c97a193994e672373bc5f0e97ca4ac7dd706
X-GitHub-Login: WojciechSadowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/changedetection-io/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index 93b6b9993991..918a95f10788 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -30,6 +30,7 @@ python3.pkgs.buildPythonApplication rec {
       dnspython
       elementpath
       eventlet
+      extruct
       feedgen
       flask
       flask-compress
