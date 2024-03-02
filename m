From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CODEOWNERS: add JulienMalka to systemd-boot's NixOS tests
Date: Sat, 02 Mar 2024 22:35:00 +0000
Message-ID: <292900.patch.9b8a41a5eaeb@nixpkgs.nixlore.dev>
In-Reply-To: <292900@nixpkgs.nixlore.dev>
References: <292900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292900/commits/9b8a41a5eaebcc5b7067da3dd569d649bd04967c
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 278e11ce6863..d203bf4845ec 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -112,6 +112,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @raitobezarius @ma27
 
 # Systemd-boot
 /nixos/modules/system/boot/loader/systemd-boot      @JulienMalka
+/nixos/tests/systemd-boot.nix                       @JulienMalka
 
 # Images and installer media
 /nixos/modules/installer/cd-dvd/            @samueldr
