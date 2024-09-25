From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] CODEOWNERS: add COSMIC Desktop Environment
Date: Wed, 25 Sep 2024 09:24:23 +0000
Message-ID: <344397.patch.f54412dd9eb2@nixpkgs.nixlore.dev>
In-Reply-To: <344397@nixpkgs.nixlore.dev>
References: <344397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344397/commits/f54412dd9eb269c7c6a744dfbfca1cc8a08c0099
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 6521a59e6443..20cf2c4e7dec 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -201,6 +201,11 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/kde @K900 @NickCao @SuperSandro2000 @ttuegel
 /maintainers/scripts/kde @K900 @NickCao @SuperSandro2000 @ttuegel
 
+# COSMIC Desktop Environment
+/pkgs/by-name/co/cosmic-* @Aleksanaa
+/nixos/modules/services/desktop-managers/cosmic.nix @Aleksanaa
+/nixos/modules/services/display-managers/cosmic-greeter.nix @Aleksanaa
+
 # PostgreSQL and related stuff
 /pkgs/servers/sql/postgresql @thoughtpolice
 /nixos/modules/services/databases/postgresql.xml @thoughtpolice
