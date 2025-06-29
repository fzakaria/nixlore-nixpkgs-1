From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .git-blame-ignore-revs: add formatting change for READMEs
Date: Sun, 29 Jun 2025 19:33:25 +0000
Message-ID: <421095.patch.0cbe63b03b73@nixpkgs.nixlore.dev>
In-Reply-To: <421095@nixpkgs.nixlore.dev>
References: <421095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421095/commits/0cbe63b03b737bd2413dab3b92f5385c49aeab68
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 7af44d86a9ac..5d3c35edb4d4 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -269,3 +269,9 @@ a034fb50f79816c6738fb48b48503b09ea3b0132
 
 # nixos/redmine: Get rid of global lib expansions
 d7f1102f04c58b2edfc74c9a1d577e3aebfca775
+
+# **/README.md: one sentence per line
+3d505c03610b6102af6d870ae3506a151cef1f68
+60e35e4ded6e91524364a74b3b4ec233ed9321f2
+99f2e655d9db009ee0b4ede3edced5f6c882c7f4
+b4532efe93882ae2e3fc579929a42a5a56544146
