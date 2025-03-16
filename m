From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2: add rorosen as maintainer
Date: Sun, 16 Mar 2025 12:50:18 +0000
Message-ID: <390377.patch.6017e85fe74b@nixpkgs.nixlore.dev>
In-Reply-To: <390377@nixpkgs.nixlore.dev>
References: <390377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390377/commits/6017e85fe74b67c7156ccc239fb754984c6440ad
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/rke2/builder.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index 21c173021bd4..88003eebcbde 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -137,6 +137,7 @@ let
       changelog = "https://github.com/rancher/rke2/releases/tag/v${version}";
       license = licenses.asl20;
       maintainers = with maintainers; [
+        rorosen
         zimbatm
         zygot
       ];
