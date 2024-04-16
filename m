From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jackett: Set meta.mainProgram
Date: Tue, 16 Apr 2024 12:31:44 +0000
Message-ID: <304540.patch.e075db80eae0@nixpkgs.nixlore.dev>
In-Reply-To: <304540@nixpkgs.nixlore.dev>
References: <304540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304540/commits/e075db80eae088a11fde7229e01e0e176e0cae04
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 64524dd53309..add662be6e53 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -44,5 +44,6 @@ buildDotnetModule rec {
     changelog = "https://github.com/Jackett/Jackett/releases/tag/v${version}";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ edwtjo nyanloutre purcell ];
+    mainProgram = "jackett";
   };
 }
