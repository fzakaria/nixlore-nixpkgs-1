From: "command_block" <mtf@ik.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fishPlugins.fifc: add maintainer
Date: Fri, 10 May 2024 10:06:52 +0000
Message-ID: <310552.patch.f5d5d36be9e8@nixpkgs.nixlore.dev>
In-Reply-To: <310552@nixpkgs.nixlore.dev>
References: <310552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310552/commits/f5d5d36be9e80251228c9ee043c7757ef5a03ae3
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fifc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
index f464333dd5ea..d49af51331e6 100644
--- a/pkgs/shells/fish/plugins/fifc.nix
+++ b/pkgs/shells/fish/plugins/fifc.nix
@@ -32,6 +32,6 @@ buildFishPlugin rec {
     description = "Fzf powers on top of fish completion engine and allows customizable completion rules";
     homepage = "https://github.com/gazorby/fifc";
     license = licenses.mit;
-    maintainers = with maintainers; [ hmajid2301 ];
+    maintainers = with maintainers; [ hmajid2301 Zh40Le1ZOOB ];
   };
 }
