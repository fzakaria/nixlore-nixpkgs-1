From: "Naxdy" <xnaxdy@hydra-development.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysimplegui: mark as broken
Date: Sat, 23 Mar 2024 18:08:59 +0000
Message-ID: <298413.patch.642b9fc72b7c@nixpkgs.nixlore.dev>
In-Reply-To: <298413@nixpkgs.nixlore.dev>
References: <298413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298413/commits/642b9fc72b7c08d47ab0f8b01c5982d956e109bc
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysimplegui/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pysimplegui/default.nix b/pkgs/development/python-modules/pysimplegui/default.nix
index a3ec40cc80cf..58deefb4f3d3 100644
--- a/pkgs/development/python-modules/pysimplegui/default.nix
+++ b/pkgs/development/python-modules/pysimplegui/default.nix
@@ -31,5 +31,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/PySimpleGUI/PySimpleGUI";
     license = licenses.unfree;
     maintainers = with maintainers; [ lucasew ];
+    broken = true; # update to v5 broke the package, it now needs rsa and is trying to access an X11 socket?
   };
 }
