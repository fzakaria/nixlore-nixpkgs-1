From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nrr: update .git-blame-ignore-revs
Date: Wed, 14 Aug 2024 09:38:00 +0000
Message-ID: <334578.patch.ff5ec08ff3e5@nixpkgs.nixlore.dev>
In-Reply-To: <334578@nixpkgs.nixlore.dev>
References: <334578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334578/commits/ff5ec08ff3e57e73ebbc15f97d479bc1d17799ab
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 8fec6f3ce6ce..04f9ae0c7302 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -162,3 +162,6 @@ fc7a83f8b62e90de5679e993d4d49ca014ea013d
 
 # darwin.stdenv: format with nixfmt-rfc-style (#333962)
 93c10ac9e561c6594d3baaeaff2341907390d9b8
+
+# nrr: format with nixfmt-rfc-style (#334578)
+cffc27daf06c77c0d76bc35d24b929cb9d68c3c9
