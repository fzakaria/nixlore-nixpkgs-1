From: "Sanskarzz" <sanskar.gur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] maintainers: add [ Sanskarzz ]
Date: Tue, 27 Feb 2024 17:36:15 +0000
Message-ID: <291892.patch.c058f1000e49@nixpkgs.nixlore.dev>
In-Reply-To: <291892@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892/commits/c058f1000e49ee4df11e5ac60ef79fa4a5d57a0f
X-GitHub-Login: Sanskarzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sanskarzz <sanskar.gur@gmail.com>
---
 .../applications/networking/cluster/kyverno-chainsaw/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix b/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
index a89a7aad21e9..3f3f8d09506d 100644
--- a/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
+++ b/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
@@ -27,5 +27,6 @@ buildGoModule rec {
     changelog = "https://github.com/kyverno/chainsaw/releases/tag/v${version}";
     license = licenses.asl20;
     mainProgram = "chainsaw";
+    maintainers = with maintainers; [ Sanskarzz ];
   };
 }
