From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] rl-2405: add `ssh3` NixOS module
Date: Sat, 16 Dec 2023 11:33:26 +0000
Message-ID: <274704.patch.ded3b19eefde@nixpkgs.nixlore.dev>
In-Reply-To: <274704@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704/commits/ded3b19eefde909c106687a05947c377c49ca764
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/doc/manual/release-notes/rl-2411.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index ab02e6888f8d..f1730a5ca8db 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -19,6 +19,8 @@
 
 - [Renovate](https://github.com/renovatebot/renovate), a dependency updating tool for various git forges and language ecosystems. Available as [services.renovate](#opt-services.renovate.enable).
 
+- [ssh3](https://github.com/francoismichel/ssh3), an **unaudited and experimental** alternative to OpenSSH and Dropbear, incompatible with the SSHv2 protocol, [based on HTTP/3](https://datatracker.ietf.org/doc/draft-michel-ssh3/). Available as [`services.ssh3-server`](#opt-services.ssh3-server.enable).
+
 ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
 
 - `androidenv.androidPkgs_9_0` has been removed, and replaced with `androidenv.androidPkgs` for a more complete Android SDK including support for Android 9 and later.
