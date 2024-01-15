From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: add missing anchor for Linux Rust
Date: Mon, 15 Jan 2024 17:21:22 +0000
Message-ID: <281181.patch.8966653d2457@nixpkgs.nixlore.dev>
In-Reply-To: <281181@nixpkgs.nixlore.dev>
References: <281181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281181/commits/8966653d2457294b27a264532effe9ffa591d868
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: ec2016dda402 ("doc: explain how to enable Rust support in the Linux kernel")
---
 nixos/doc/manual/configuration/linux-kernel.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
index 99c94fe64e82..31d8d1a7d0cf 100644
--- a/nixos/doc/manual/configuration/linux-kernel.chapter.md
+++ b/nixos/doc/manual/configuration/linux-kernel.chapter.md
@@ -92,7 +92,7 @@ To use your custom kernel package in your NixOS configuration, set
 boot.kernelPackages = pkgs.linuxPackagesFor yourCustomKernel;
 ```
 
-## Rust
+## Rust {#sec-linux-rust}
 
 The Linux kernel does not have Rust language support enabled by
 default. For kernel versions 6.7 or newer, experimental Rust support
