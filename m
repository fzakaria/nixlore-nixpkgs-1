From: "vieta" <topologicrose@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/license: add zsh license
Date: Wed, 22 May 2024 19:52:01 +0000
Message-ID: <313769.patch.15718cc856f7@nixpkgs.nixlore.dev>
In-Reply-To: <313769@nixpkgs.nixlore.dev>
References: <313769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313769/commits/15718cc856f7f856cf16dcfcc6c356475760ea4c
X-GitHub-Login: yVieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 77a191e8cad3..16efe6a0d0be 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1271,6 +1271,11 @@ in mkLicense lset) ({
     fullName = "zlib License";
   };
 
+  zsh = {
+    url = "https://github.com/zsh-users/zsh/blob/master/LICENCE";
+    fulllName = "Zsh License";
+  };
+
   zpl20 = {
     spdxId = "ZPL-2.0";
     fullName = "Zope Public License 2.0";
