From: "pinkcreeper100" <35699052+pinkcreeper100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: add meta.mainProgram
Date: Mon, 20 Nov 2023 17:19:43 +0000
Message-ID: <268768.patch.761fb4f17346@nixpkgs.nixlore.dev>
In-Reply-To: <268768@nixpkgs.nixlore.dev>
References: <268768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268768/commits/761fb4f17346cf29a4d4c267c91ee4f695ffda8c
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/localsend/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
index 87e0eb25dd40..09987ab58719 100644
--- a/pkgs/applications/networking/localsend/default.nix
+++ b/pkgs/applications/networking/localsend/default.nix
@@ -60,6 +60,7 @@ let
     homepage = "https://localsend.org/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.mit;
+    mainProgram = "localsend";
     maintainers = with maintainers; [ sikmir ];
     platforms = builtins.attrNames srcs;
   };
