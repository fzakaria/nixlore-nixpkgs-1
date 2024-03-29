From: "Silvan Mosberger" <github@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update lib/types.nix
Date: Fri, 29 Mar 2024 12:34:21 +0000
Message-ID: <299986.patch.335a0a4e2291@nixpkgs.nixlore.dev>
In-Reply-To: <299986@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986/commits/335a0a4e229114c2b30c1d9f01f74c030a2e90b9
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/types.nix b/lib/types.nix
index eb643c80cd69..e9bc939478c5 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -328,6 +328,7 @@ rec {
           "signedInt${toString bit}" "${toString bit} bit signed integer";
 
       in {
+        # TODO: Deduplicate with docs in nixos/doc/manual/development/option-types.section.md
         /**
           An int with a fixed range.
 
