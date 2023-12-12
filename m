From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] urlscan: set meta.mainProgram
Date: Tue, 12 Dec 2023 01:49:08 +0000
Message-ID: <273691.patch.af4c68a04a8f@nixpkgs.nixlore.dev>
In-Reply-To: <273691@nixpkgs.nixlore.dev>
References: <273691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273691/commits/af4c68a04a8fb5cca5b45dc5e4fd3504b6e83f97
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1dfada3106469f6be4580c66bcb6b59779dcfb2b)
---
 pkgs/applications/misc/urlscan/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/urlscan/default.nix b/pkgs/applications/misc/urlscan/default.nix
index e69b6330fef8..cd6964325106 100644
--- a/pkgs/applications/misc/urlscan/default.nix
+++ b/pkgs/applications/misc/urlscan/default.nix
@@ -39,5 +39,6 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/firecat53/urlscan/releases/tag/${version}";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ dpaetzel ];
+    mainProgram = "urlscan";
   };
 }
