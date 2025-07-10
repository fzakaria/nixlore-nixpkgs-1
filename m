From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] .git-blame-ignore-revs: ignore sorting of elisp package overrides
Date: Thu, 10 Jul 2025 16:47:52 +0000
Message-ID: <424100.patch.09776379c809@nixpkgs.nixlore.dev>
In-Reply-To: <424100@nixpkgs.nixlore.dev>
References: <424100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424100/commits/09776379c8095ab4ed3646819509cc342192cc0b
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 9156c6563ec7..bf70344d74f1 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -278,3 +278,6 @@ d7f1102f04c58b2edfc74c9a1d577e3aebfca775
 60e35e4ded6e91524364a74b3b4ec233ed9321f2
 99f2e655d9db009ee0b4ede3edced5f6c882c7f4
 b4532efe93882ae2e3fc579929a42a5a56544146
+
+# emacs: keep elpa/nongnu/melpa package overrides sorted
+9f2faf683ed48704aa17f693208a13aa64e22181
