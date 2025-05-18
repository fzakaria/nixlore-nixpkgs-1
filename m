From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clamsmtp: drop
Date: Sun, 18 May 2025 11:10:45 +0000
Message-ID: <408043.r2848897295@nixpkgs.nixlore.dev>
In-Reply-To: <408043@nixpkgs.nixlore.dev>
References: <408043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408043#pullrequestreview-2848897295
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```diff
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 94cf7428e09d..28c1ef3a6b49 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -102,6 +102,10 @@ in
       "services"
       "chronos"
     ] "The corresponding package was removed from nixpkgs.")
+    (mkRemovedOptionModule [
+      "services"
+      "clamsmtp"
+    ] "The corresponding package was removed from nixpkgs.")
     (mkRemovedOptionModule [ "services" "confluence" ]
       "Atlassian software has been removed, as support for the Atlassian Server products ended in February 2024 and there was insufficient interest in maintaining the Atlassian Data Center replacements"
     )
```
