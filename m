From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/35] zulip-term: use pytest-cov-stub
Date: Tue, 17 Jun 2025 04:23:24 +0000
Message-ID: <417430.patch.a159df709e55@nixpkgs.nixlore.dev>
In-Reply-To: <417430@nixpkgs.nixlore.dev>
References: <417430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417430/commits/a159df709e556b695cfa9dda3c64aefb3a57c282
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zulip-term/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zu/zulip-term/package.nix b/pkgs/by-name/zu/zulip-term/package.nix
index d8e3da694844..3ce923be7dba 100644
--- a/pkgs/by-name/zu/zulip-term/package.nix
+++ b/pkgs/by-name/zu/zulip-term/package.nix
@@ -67,7 +67,7 @@ buildPythonApplication rec {
     ]
     ++ (with python3.pkgs; [
       pytestCheckHook
-      pytest-cov
+      pytest-cov-stub
       pytest-mock
     ]);
 
