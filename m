From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncall: mark as broken
Date: Thu, 13 Jun 2024 08:36:09 +0000
Message-ID: <319519.patch.935505747263@nixpkgs.nixlore.dev>
In-Reply-To: <319519@nixpkgs.nixlore.dev>
References: <319519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319519/commits/9355057472638b6269edc72dac967756ff22bdb5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncall/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sy/syncall/package.nix b/pkgs/by-name/sy/syncall/package.nix
index 5ad793b672a2..1e6392c9e6d0 100644
--- a/pkgs/by-name/sy/syncall/package.nix
+++ b/pkgs/by-name/sy/syncall/package.nix
@@ -69,5 +69,8 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/bergercookie/syncall";
     license = licenses.mit;
     maintainers = with maintainers; [ raitobezarius ];
+    # Upstream issue making it practically unusable:
+    # https://github.com/bergercookie/syncall/issues/99
+    broken = true;
   };
 }
