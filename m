From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] .git-blame-ignore-revs: Add python packages reformat
Date: Wed, 22 May 2024 10:02:07 +0000
Message-ID: <313628.patch.42961a65a97b@nixpkgs.nixlore.dev>
In-Reply-To: <313628@nixpkgs.nixlore.dev>
References: <313628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313628/commits/42961a65a97bcd9291a9693ddf89bceee7aba2f2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index c0a31e826ac0..3ce4c34c30f3 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -114,3 +114,6 @@ fb0e5be84331188a69b3edd31679ca6576edb75a
 
 # k3s: format with nixfmt-rfc-style
 6cfcd3c75428ede517bc6b15a353d704837a2830
+
+# python3Packages: format with nixfmt
+59b1aef59071cae6e87859dc65de973d2cc595c0
