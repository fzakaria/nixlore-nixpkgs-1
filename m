From: "Alex Kretzschmar" <alexktz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] line ending fix for lint
Date: Thu, 15 Feb 2024 22:19:33 +0000
Message-ID: <289152.patch.8b69df67f579@nixpkgs.nixlore.dev>
In-Reply-To: <289152@nixpkgs.nixlore.dev>
References: <289152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289152/commits/8b69df67f579fa944b111247693285d586794d3e
X-GitHub-Login: ironicbadger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/figurine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/figurine/default.nix b/pkgs/tools/text/figurine/default.nix
index df369b684753..4bbebbaa0b43 100644
--- a/pkgs/tools/text/figurine/default.nix
+++ b/pkgs/tools/text/figurine/default.nix
@@ -26,4 +26,4 @@ buildGoModule {
     license = licenses.asl20;
     maintainers = with maintainers; [ ironicbadger ];
   };
-}
\ No newline at end of file
+}
