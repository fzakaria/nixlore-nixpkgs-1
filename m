From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/nebula: Fix typo, chown -> chmod
Date: Thu, 10 Oct 2024 07:06:11 +0000
Message-ID: <347678.patch.89abe3c6107f@nixpkgs.nixlore.dev>
In-Reply-To: <347678@nixpkgs.nixlore.dev>
References: <347678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347678/commits/89abe3c6107f588c57213d5742ba8307da6a714b
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nebula.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/nebula.nix b/nixos/tests/nebula.nix
index 6c468153d5b2..124be2332196 100644
--- a/nixos/tests/nebula.nix
+++ b/nixos/tests/nebula.nix
@@ -136,9 +136,9 @@ in
       ${name}.start()
       ${name}.succeed(
           "mkdir -p /root/.ssh",
-          "chown 700 /root/.ssh",
+          "chmod 700 /root/.ssh",
           "cat '${snakeOilPrivateKey}' > /root/.ssh/id_snakeoil",
-          "chown 600 /root/.ssh/id_snakeoil",
+          "chmod 600 /root/.ssh/id_snakeoil",
           "mkdir -p /root"
       )
     '';
