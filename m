From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .git-blame-ignore-revs: fix commit id
Date: Sat, 11 May 2024 15:05:13 +0000
Message-ID: <310871.patch.fe14ef188f18@nixpkgs.nixlore.dev>
In-Reply-To: <310871@nixpkgs.nixlore.dev>
References: <310871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310871/commits/fe14ef188f18ada946bbcc599dfe126ff05c4080
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in the same PR that did the reformatting, so when that
PR was rebased and merged, the commit id here became out of date.

Fixes: cbaab2f88310 ("git-blame-ignore-revs: format k3s with nixfmt-rfc-style")
---
 .git-blame-ignore-revs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 74e4fa9ba4eb..c0a31e826ac0 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -113,4 +113,4 @@ fb0e5be84331188a69b3edd31679ca6576edb75a
 3fe3b055adfc020e6a923c466b6bcd978a13069a
 
 # k3s: format with nixfmt-rfc-style
-0b7900d5e8e0bcac89e14a52d3e840f9201e9f47
+6cfcd3c75428ede517bc6b15a353d704837a2830
