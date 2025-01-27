From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/25] astroid: mark broken
Date: Mon, 27 Jan 2025 21:50:01 +0000
Message-ID: <377415.patch.d113ce49b842@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415/commits/d113ce49b842ae8a5886cb67ccb3c08c7b704de5
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/astroid/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
index e0a09434a9d9..59eba0b93151 100644
--- a/pkgs/applications/networking/mailreaders/astroid/default.nix
+++ b/pkgs/applications/networking/mailreaders/astroid/default.nix
@@ -96,5 +96,7 @@ stdenv.mkDerivation rec {
     ];
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
+    # error: 'is_regular' was not declared in this scope
+    broken = true;
   };
 }
