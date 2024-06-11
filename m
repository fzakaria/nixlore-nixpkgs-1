From: "Quentin Aristote" <62126931+qaristote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mention the minimal profile enables the noXlibs option
Date: Tue, 11 Jun 2024 19:40:41 +0000
Message-ID: <319122.patch.e726d4fa3257@nixpkgs.nixlore.dev>
In-Reply-To: <319122@nixpkgs.nixlore.dev>
References: <319122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319122/commits/e726d4fa3257b95551fe0432c30460597331fad3
X-GitHub-Login: qaristote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/configuration/profiles/minimal.section.md  | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/configuration/profiles/minimal.section.md b/nixos/doc/manual/configuration/profiles/minimal.section.md
index daf3822d0f20..4c9e8662e695 100644
--- a/nixos/doc/manual/configuration/profiles/minimal.section.md
+++ b/nixos/doc/manual/configuration/profiles/minimal.section.md
@@ -9,8 +9,9 @@ only support the user-selected locale,
 and [disables sound](#opt-sound.enable).
 
 With this profile enabled, a lot of package derivations will differ from the
-ones available for download in the binary cache (because they are built with
-X libraries enabled by default), and will thus have to be built locally.
-Hence, while configurations built using this profile may be appropriate for
-machines with low resources, the configurations themselves should still be
-built on more powerful machines.
+ones available for download in the binary cache (because the derivations in
+the binary cache are built with X libraries enabled by default, while the
+minimal profile disables these libraries through the `noXlibs` option), and
+will thus have to be built locally. Hence, while configurations built using
+this profile may be appropriate for machines with low resources, the
+configurations themselves should still be built on more powerful machines.
