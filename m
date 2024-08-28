From: "Fernando Ayats" <ayatsfer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/freshrss: improve description for virtualHost
Date: Wed, 28 Aug 2024 08:27:17 +0000
Message-ID: <337895.patch.b21bec17eb4c@nixpkgs.nixlore.dev>
In-Reply-To: <337895@nixpkgs.nixlore.dev>
References: <337895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337895/commits/b21bec17eb4c94cd993f8fc7fa356c68dd8a33d7
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/freshrss.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index 53366e2c891e..9a6556676597 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -135,6 +135,8 @@ in
       default = "freshrss";
       description = ''
         Name of the nginx virtualhost to use and setup. If null, do not setup any virtualhost.
+        You may need to configure the virtualhost further through services.nginx.virtualHosts.<virtualhost>,
+        for example to enable SSL.
       '';
     };
 
