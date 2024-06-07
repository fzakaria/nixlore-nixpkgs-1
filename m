From: "Pedro O. A. Regis" <pedroalencarregis@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: removes extra backtick
Date: Fri, 07 Jun 2024 18:02:02 +0000
Message-ID: <318061.patch.015e29a742b6@nixpkgs.nixlore.dev>
In-Reply-To: <318061@nixpkgs.nixlore.dev>
References: <318061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318061/commits/015e29a742b6b59946f947d65300e8c524e1f88b
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/running-nixos-tests-interactively.section.md    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
index 4b8385d7e0d9..422dbf174ad5 100644
--- a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
@@ -44,7 +44,7 @@ As an alternative, you can proxy the guest shell to a local TCP server by first
 starting a TCP server in a terminal using the command:
 
 ```ShellSession
-$ socat 'READLINE,PROMPT=$ ' tcp-listen:4444,reuseaddr`
+$ socat 'READLINE,PROMPT=$ ' tcp-listen:4444,reuseaddr
 ```
 
 In the terminal where the test driver is running, connect to this server by
