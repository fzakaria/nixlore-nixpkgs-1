From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update nixos/modules/services/databases/postgresql.nix
Date: Mon, 04 Nov 2024 20:37:47 +0000
Message-ID: <353707.patch.2b3a2f48942f@nixpkgs.nixlore.dev>
In-Reply-To: <353707@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707/commits/2b3a2f48942f78359068c464eb5a0c945b71c6a1
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/databases/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 215828699827..2b38b3b65cec 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -379,7 +379,7 @@ in
           The value takes the form of a comma-separated list of host names and/or numeric IP addresses.
           The special entry `*` corresponds to all available IP interfaces.
 
-          See the PostgreSQL documentation on [listen_address](https://www.postgresql.org/docs/16/runtime-config-connection.html#GUC-LISTEN-ADDRESSES).
+          See the PostgreSQL documentation on [listen_address](https://www.postgresql.org/docs/current/runtime-config-connection.html#GUC-LISTEN-ADDRESSES).
         '';
       };
 
