From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mayavi: mark as broken on python 3.13
Date: Mon, 07 Jul 2025 10:58:06 +0000
Message-ID: <423164.c3044500013@nixpkgs.nixlore.dev>
In-Reply-To: <423164@nixpkgs.nixlore.dev>
References: <423164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423164#issuecomment-3044500013
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
kirillvr@hagi:~/nixpkgs]$ git diff
diff --git a/pkgs/development/libraries/vtk/9.x.nix b/pkgs/development/libraries/vtk/9.x.nix
index 3734c20f0e05..eb73bdaa5733 100644
--- a/pkgs/development/libraries/vtk/9.x.nix
+++ b/pkgs/development/libraries/vtk/9.x.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  majorVersion = "9.2";
-  minorVersion = "6";
-  sourceSha256 = "sha256-BvyNScTlb0mMQPyzilY+2NTsMTWNAQHomI8LtNU53RI=";
+  majorVersion = "9.5";
+  minorVersion = "0";
+  sourceSha256 = "sha256-BK6GJGuVV8a2GvvFNKbfCZJE+8jzk3+C5rwFcJU6+H0=";
 }

[kirillvr@hagi:~/nixpkgs]$ nix-build -A python3Packages.mayavi
/nix/store/i17jxpfjki1fab6qrzmyl1n2lk32bfs7-python3.13-mayavi-4.8.3


```
