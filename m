From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] team-list: drop from LLVM team
Date: Thu, 28 Mar 2024 20:01:04 +0000
Message-ID: <299821.patch.e15b353811f6@nixpkgs.nixlore.dev>
In-Reply-To: <299821@nixpkgs.nixlore.dev>
References: <299821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299821/commits/e15b353811f67e1e26cdf99a8df7ae7d666802eb
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fresh developers have appeared, it's time to pass on the baton.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7a695f4fbc27..60c5c7dadf55 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -559,7 +559,6 @@ with lib.maintainers; {
       ericson2314
       lovek323
       qyliss
-      raitobezarius
       RossComputerGuy
       rrbutani
       sternenseemann
