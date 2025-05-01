From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] thunderbird-bin: make ESR version default for release branch
Date: Thu, 01 May 2025 04:21:17 +0000
Message-ID: <403212.patch.fcd3ffc6119c@nixpkgs.nixlore.dev>
In-Reply-To: <403212@nixpkgs.nixlore.dev>
References: <403212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403212/commits/fcd3ffc6119c14deade90ed155127918199f55fc
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e00f1c02bb3d..21bd77e5e152 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17725,7 +17725,7 @@ with pkgs;
   thunderbird-128-unwrapped = thunderbirdPackages.thunderbird-128;
   thunderbird-128 = wrapThunderbird thunderbirdPackages.thunderbird-128 { };
 
-  thunderbird-bin = thunderbird-latest-bin;
+  thunderbird-bin = thunderbird-esr-bin;
   thunderbird-latest-bin = wrapThunderbird thunderbird-latest-bin-unwrapped {
     applicationName = "thunderbird";
     pname = "thunderbird-bin";
