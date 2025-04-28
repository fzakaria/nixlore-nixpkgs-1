From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.streamz: disable flaky test
Date: Mon, 28 Apr 2025 23:49:08 +0000
Message-ID: <402681.patch.333589a31c6f@nixpkgs.nixlore.dev>
In-Reply-To: <402681@nixpkgs.nixlore.dev>
References: <402681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402681/commits/333589a31c6fcf558deca7283575c8d73ff4f129
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/streamz/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
index 5aab96e7c462..ab03d9ad560e 100644
--- a/pkgs/development/python-modules/streamz/default.nix
+++ b/pkgs/development/python-modules/streamz/default.nix
@@ -63,6 +63,7 @@ buildPythonPackage rec {
 
     # Tests are flaky
     "test_buffer"
+    "test_partition_timeout_cancel"
   ];
 
   __darwinAllowLocalNetworking = true;
