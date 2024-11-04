From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update nixos/modules/services/databases/postgresql.nix
Date: Mon, 04 Nov 2024 20:37:45 +0000
Message-ID: <353707.patch.eb007a3c9e8c@nixpkgs.nixlore.dev>
In-Reply-To: <353707@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707/commits/eb007a3c9e8c66c83ce026c8b5161eebf92efe3e
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/databases/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index ae87472923d4..ca790a787df4 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -377,7 +377,7 @@ in
         description = ''
           The TCP/IP address(es) on which the server is to listen for connections from client applications.
           The value takes the form of a comma-separated list of host names and/or numeric IP addresses.
-          The special entry * corresponds to all available IP interfaces.
+          The special entry `*` corresponds to all available IP interfaces.
 
           See the PostgreSQL documentation on [listen_address](https://www.postgresql.org/docs/16/runtime-config-connection.html#GUC-LISTEN-ADDRESSES).
         '';
