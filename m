From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] datadog-agent: add missing Go tag
Date: Sun, 28 Jan 2024 16:39:15 +0000
Message-ID: <284568.patch.d1a71587d57e@nixpkgs.nixlore.dev>
In-Reply-To: <284568@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568/commits/d1a71587d57edfb8aa13928191f2ab6f87ad1dbf
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 4116e28858ed..4f84db3a032b 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -65,6 +65,7 @@ in buildGoModule rec {
     "log"
     "secrets"
     "zlib"
+    "kubeapiserver"
   ]
   ++ lib.optionals withSystemd [ "systemd" ]
   ++ extraTags;
