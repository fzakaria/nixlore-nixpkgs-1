From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .git-blame-ignore-revs: add meta.teams treewide
Date: Mon, 21 Apr 2025 05:07:21 +0000
Message-ID: <400458.patch.50063b9fe436@nixpkgs.nixlore.dev>
In-Reply-To: <400458@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458/commits/50063b9fe4363e89eedc4b72628e7d19b3707987
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 834d6c30c5e4..1e37e6f68ffe 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -263,3 +263,6 @@ a4f7e161b380b35b2f7bc432659a95fd71254ad8
 
 # nix-builder-vm: nixfmt-rfc-style
 a034fb50f79816c6738fb48b48503b09ea3b0132
+
+# treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
+05580f4b4433fda48fff30f60dfd303d6ee05d21
