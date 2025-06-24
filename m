From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/README.md: document expected commit title format for maintainer additions
Date: Tue, 24 Jun 2025 21:21:56 +0000
Message-ID: <419690.patch.129709a08292@nixpkgs.nixlore.dev>
In-Reply-To: <419690@nixpkgs.nixlore.dev>
References: <419690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419690/commits/129709a082920e9db7de7080d11b3354c905c855
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already in (i think) CONTRIBUTING.md, but repetition both legitimizes and is more discoverable.
---
 maintainers/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index faa9a3a2cc9b..cb9ff4f36437 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -42,7 +42,7 @@ package's `meta.maintainers` list, and send a PR with the changes.
 
 If you're adding yourself as a maintainer as part of another PR (in which
 you become a maintainer of a package, for example), make your change to
-`maintainer-list.nix` in a separate commit.
+`maintainer-list.nix` in a separate commit titled `maintainers: add <name>`.
 
 ### How to lose maintainer status
 
