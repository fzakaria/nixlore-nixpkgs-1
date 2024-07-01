From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] .git-blame-ignore-revs: add mdDoc refactor
Date: Mon, 01 Jul 2024 13:55:19 +0000
Message-ID: <323813.patch.d76cc90a9e46@nixpkgs.nixlore.dev>
In-Reply-To: <323813@nixpkgs.nixlore.dev>
References: <323813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323813/commits/d76cc90a9e46886a32c89cba6e741df078ea933e
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 7d9dde972481..b1c4f7b1f40a 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -129,3 +129,9 @@ f8c4a98e8e138e21353a2c33b90db3359f539b37
 
 # vscode-extensions.*: format with nixfmt (RFC 166)
 7bf9febfa6271012b1ef86647a3a06f06875fdcf
+
+# remove uses of mdDoc (#303841)
+1a24330f792c8625746d07d842290e6fd95ae6f9
+acd0e3898feb321cb9a71a0fd376f1157d0f4553
+1b28414d2886c57343864326dbb745a634d3e37d
+6afb255d976f85f3359e4929abd6f5149c323a02
