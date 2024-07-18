From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tctl: point to temporal-cli.tctl
Date: Thu, 18 Jul 2024 03:46:59 +0000
Message-ID: <328081.patch.cf836786b6fc@nixpkgs.nixlore.dev>
In-Reply-To: <328081@nixpkgs.nixlore.dev>
References: <328081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328081/commits/cf836786b6fcfd3c7805cf8b177d1f19dbe6c41d
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d503b2b695ec..41a64567809c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34270,6 +34270,8 @@ with pkgs;
 
   temporal-cli = callPackage ../applications/networking/cluster/temporal-cli { };
 
+  tctl = temporal-cli.tctl;
+
   temporalite = callPackage ../applications/networking/cluster/temporalite { };
 
   tenacity = callPackage ../applications/audio/tenacity { };
