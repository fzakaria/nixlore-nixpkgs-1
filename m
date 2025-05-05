From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: add missing dependencies to update script
Date: Mon, 05 May 2025 15:03:47 +0000
Message-ID: <404392.patch.12203133cd8a@nixpkgs.nixlore.dev>
In-Reply-To: <404392@nixpkgs.nixlore.dev>
References: <404392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404392/commits/12203133cd8a875decd5df8c9f1a9696592a6edc
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/update-script.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/k3s/update-script.sh b/pkgs/applications/networking/cluster/k3s/update-script.sh
index 8dc14006ee0f..bb77d1e53674 100755
--- a/pkgs/applications/networking/cluster/k3s/update-script.sh
+++ b/pkgs/applications/networking/cluster/k3s/update-script.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnugrep gnused jq nurl yq-go
+#!nix-shell -i bash -p curl git gnugrep gnused go jq nurl yq-go
 
 set -x -eu -o pipefail
 
