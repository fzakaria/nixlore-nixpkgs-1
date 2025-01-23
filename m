From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add ngi2025 members to ngi team
Date: Thu, 23 Jan 2025 20:22:21 +0000
Message-ID: <376208.patch.e99aa48a11c1@nixpkgs.nixlore.dev>
In-Reply-To: <376208@nixpkgs.nixlore.dev>
References: <376208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376208/commits/e99aa48a11c188184e980b46ce08ebc95f7037fa
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4778365d5c9a..662f0bae9e4a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -826,8 +826,13 @@ with lib.maintainers;
 
   ngi = {
     members = [
+      OPNA2608
       eljamm
+      erethon
+      erictapen
       fricklerhandwerk
+      julienmalka
+      wamirez
       wegank
     ];
     scope = "Maintain NGI-supported software.";
