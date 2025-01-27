From: "jecaro" <jeancharles.quillet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.systranything: unbreak
Date: Mon, 27 Jan 2025 21:16:33 +0000
Message-ID: <377408.patch.0ff6311c4deb@nixpkgs.nixlore.dev>
In-Reply-To: <377408@nixpkgs.nixlore.dev>
References: <377408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377408/commits/0ff6311c4debc6d782601c36e99b541747857229
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/transitive-broken.yaml             | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 085833464437..1d1be842b19b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -3838,7 +3838,6 @@ dont-distribute-packages:
  - sys-process
  - syslog
  - systemstats
- - systranything
  - t3-client
  - ta
  - tag-stream
