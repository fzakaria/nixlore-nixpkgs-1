From: "Florent Charpentier" <114689807+C0Florent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.mkEnableOption: fix syntax error in example comment
Date: Mon, 09 Jun 2025 22:03:45 +0000
Message-ID: <415426.patch.b6bb27bc38c7@nixpkgs.nixlore.dev>
In-Reply-To: <415426@nixpkgs.nixlore.dev>
References: <415426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415426/commits/b6bb27bc38c761e51020050182daa23fef3db05f
X-GitHub-Login: C0Florent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 198f3eef47df..25f5cefb5da9 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -170,8 +170,8 @@ rec {
 
             config.foo.enable = true;
           }
-        ]:
-      }
+        ];
+      };
     in
     eval.config
     => { foo.enable = true; }
