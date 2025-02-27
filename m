From: =?utf-8?q?Stefan_N=C3=BCrnberger?= <stefan.nuernberger@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add snu to cyberus
Date: Thu, 27 Feb 2025 12:59:23 +0000
Message-ID: <385544.patch.a24e146d7bde@nixpkgs.nixlore.dev>
In-Reply-To: <385544@nixpkgs.nixlore.dev>
References: <385544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385544/commits/a24e146d7bde2061f7a9e93470dee34ab77c9951
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index dbdf1dbec75c..f5e3514a10e5 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -221,6 +221,7 @@ with lib.maintainers;
     members = [
       xanderio
       blitz
+      snu
     ];
     scope = "Team for Cyberus Technology employees who collectively maintain packages.";
     shortName = "Cyberus Technology employees";
