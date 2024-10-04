From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] .git-blame-ignore-revs: add percona reformatting
Date: Fri, 04 Oct 2024 13:57:18 +0000
Message-ID: <346437.patch.260613643d5f@nixpkgs.nixlore.dev>
In-Reply-To: <346437@nixpkgs.nixlore.dev>
References: <346437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346437/commits/260613643d5fec6da52b5871bc4e56c1851d5e6c
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 3ce4c34c30f3..7c6e2f2059be 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -117,3 +117,6 @@ fb0e5be84331188a69b3edd31679ca6576edb75a
 
 # python3Packages: format with nixfmt
 59b1aef59071cae6e87859dc65de973d2cc595c0
+
+# percona: apply nixfmt
+369350afcba8e6a231dd25b6a010c4e9dec713b9
