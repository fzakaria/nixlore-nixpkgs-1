From: "Quentin Aristote" <62126931+qaristote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove trailing whitespace
Date: Tue, 11 Jun 2024 19:40:40 +0000
Message-ID: <319122.patch.e2210972c877@nixpkgs.nixlore.dev>
In-Reply-To: <319122@nixpkgs.nixlore.dev>
References: <319122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319122/commits/e2210972c8779fd70a465dbf33b557db082f8950
X-GitHub-Login: qaristote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/profiles/minimal.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/profiles/minimal.section.md b/nixos/doc/manual/configuration/profiles/minimal.section.md
index 438d4daa98cc..daf3822d0f20 100644
--- a/nixos/doc/manual/configuration/profiles/minimal.section.md
+++ b/nixos/doc/manual/configuration/profiles/minimal.section.md
@@ -10,7 +10,7 @@ and [disables sound](#opt-sound.enable).
 
 With this profile enabled, a lot of package derivations will differ from the
 ones available for download in the binary cache (because they are built with
-X libraries enabled by default), and will thus have to be built locally. 
+X libraries enabled by default), and will thus have to be built locally.
 Hence, while configurations built using this profile may be appropriate for
 machines with low resources, the configurations themselves should still be
 built on more powerful machines.
