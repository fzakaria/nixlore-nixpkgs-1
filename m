From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio-bionic: 1.2.3-7 -> 1.2.6-2
Date: Fri, 11 Dec 2026 16:06:25 +0000
Message-ID: <600883.patch.2bde7c72d1cc@nixpkgs.nixlore.dev>
In-Reply-To: <600883@nixpkgs.nixlore.dev>
References: <600883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600883/commits/2bde7c72d1cc04737c50380a7bb914121d7a0bd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211160625.fXgFp1XlI3JmitxfXbOycicrj6lEB8UwfvzeN0WkeiA@z>

---
 pkgs/by-name/lm/lmstudio-bionic/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio-bionic/package.nix b/pkgs/by-name/lm/lmstudio-bionic/package.nix
index 7f20c15c94c4..011e926e74df 100644
--- a/pkgs/by-name/lm/lmstudio-bionic/package.nix
+++ b/pkgs/by-name/lm/lmstudio-bionic/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio-bionic";
 
-  version_aarch64-darwin = "1.2.3-7";
-  hash_aarch64-darwin = "sha256-4nJtdWhM36yKJ4aYh9p2mNzStXviPQgYwlkbNMiMv6c=";
-  version_x86_64-linux = "1.2.3-7";
-  hash_x86_64-linux = "sha256-XQCq4LR7IVkc/DoTPRmcFAexPJ1b7bjCBB/KyqBeXU0=";
-  version_aarch64-linux = "1.2.3-7";
-  hash_aarch64-linux = "sha256-aJG/tjZYyxtMI2jVOTdMmAkGaFSIK3mYu+bf0yVXGmM=";
+  version_aarch64-darwin = "1.2.6-2";
+  hash_aarch64-darwin = "sha256-YwOLh7S68fHcMCBiP5f3ByVJBbpkJnwfHsiqFHc3PU8=";
+  version_x86_64-linux = "1.2.6-2";
+  hash_x86_64-linux = "sha256-D5iUVftwZMm8zLXuOYo6/0pffkJHPksRMdTILcFMwfQ=";
+  version_aarch64-linux = "1.2.6-2";
+  hash_aarch64-linux = "sha256-JNk2HDAh2+Ot1AA74hyJ2veTjh0y9OQildZH/2A1m7o=";
 
   meta = {
     description = "Bionic is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
