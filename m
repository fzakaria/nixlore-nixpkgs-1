From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] Restrict the platform for x64_64-linux
Date: Sun, 15 Oct 2023 13:38:30 +0000
Message-ID: <261218.patch.a60768500247@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/a60768500247607ac845d67421381bc73b318de3
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comictagger/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
index be744b0cb3d4..93988daf5043 100644
--- a/pkgs/by-name/co/comictagger/package.nix
+++ b/pkgs/by-name/co/comictagger/package.nix
@@ -62,5 +62,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/comictagger/comictagger";
     license = licenses.asl20;
     maintainers =  [ maintainers.provenzano ];
+    platforms = [ "x86_64-linux" ];
   };
+
 }
