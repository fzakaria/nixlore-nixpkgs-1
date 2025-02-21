From: "abeltavares" <abel.tavares@conti-engineering.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pytest-cov-stub
Date: Fri, 21 Feb 2025 10:08:41 +0000
Message-ID: <383880.patch.f1e6ff8bd8a9@nixpkgs.nixlore.dev>
In-Reply-To: <383880@nixpkgs.nixlore.dev>
References: <383880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383880/commits/f1e6ff8bd8a9ebb4debd3a33d925e3068cf437e3
X-GitHub-Login: abeltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipenv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pipenv/package.nix b/pkgs/by-name/pi/pipenv/package.nix
index 0d6c9c0067f0..a3605d34ab91 100644
--- a/pkgs/by-name/pi/pipenv/package.nix
+++ b/pkgs/by-name/pi/pipenv/package.nix
@@ -68,7 +68,7 @@ buildPythonApplication rec {
     mock
     pytestCheckHook
     pytest-xdist
-    pytest-cov
+    pytest-cov-stub
     pytz
     requests
   ];
