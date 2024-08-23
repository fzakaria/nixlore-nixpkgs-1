From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] docfd: remove spurrious dependency on domainslib
Date: Fri, 23 Aug 2024 11:03:51 +0000
Message-ID: <336746.patch.eaca4f08a44b@nixpkgs.nixlore.dev>
In-Reply-To: <336746@nixpkgs.nixlore.dev>
References: <336746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336746/commits/eaca4f08a44b5460b53b4298022e81349295fc89
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docfd/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/do/docfd/package.nix b/pkgs/by-name/do/docfd/package.nix
index 3636296b8de4..18b80cf7142b 100644
--- a/pkgs/by-name/do/docfd/package.nix
+++ b/pkgs/by-name/do/docfd/package.nix
@@ -42,7 +42,6 @@ buildDunePackage' rec {
     cmdliner
     containers-data
     digestif
-    domainslib
     eio_main
     lwd
     nottui
