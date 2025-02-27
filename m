From: =?utf-8?q?Stefan_N=C3=BCrnberger?= <stefan.nuernberger@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add snu to cyberus
Date: Thu, 27 Feb 2025 15:06:17 +0000
Message-ID: <385570.patch.07f713d578fa@nixpkgs.nixlore.dev>
In-Reply-To: <385570@nixpkgs.nixlore.dev>
References: <385570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385570/commits/07f713d578fa23c0d280b8b9db3897e84b741317
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a24e146d7bde2061f7a9e93470dee34ab77c9951)
---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3582789d91f6..e6232b14d24e 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -188,6 +188,7 @@ with lib.maintainers;
     members = [
       xanderio
       blitz
+      snu
     ];
     scope = "Team for Cyberus Technology employees who collectively maintain packages.";
     shortName = "Cyberus Technology employees";
