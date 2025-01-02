From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/automx2: improve unit description
Date: Thu, 02 Jan 2025 00:16:38 +0000
Message-ID: <370074.patch.bcee5b5bd8a3@nixpkgs.nixlore.dev>
In-Reply-To: <370074@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074/commits/bcee5b5bd8a398921bcf678e397ddf162a72c9f1
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/automx2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index 723db548d4a2..71ad2063dc6e 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -98,7 +98,7 @@ in
         WorkingDirectory = "/var/lib/automx2";
       };
       unitConfig = {
-        Description = "MUA configuration service";
+        Description = "Service to automatically configure mail clients";
         Documentation = "https://rseichter.github.io/automx2/";
       };
       wantedBy = [ "multi-user.target" ];
