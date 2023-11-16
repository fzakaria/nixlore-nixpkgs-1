From: "Arjun31415" <arjunp0710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added libsecret to `runtimeDependencies`
Date: Thu, 16 Nov 2023 07:34:14 +0000
Message-ID: <267823.patch.6fa7c06a94a6@nixpkgs.nixlore.dev>
In-Reply-To: <267823@nixpkgs.nixlore.dev>
References: <267823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267823/commits/6fa7c06a94a633468beed0d5b237522d1da9a667
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/mailspring/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
index 743adf84978d..702e92c04c32 100644
--- a/pkgs/applications/networking/mailreaders/mailspring/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailspring/default.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
     openssl
     (lib.getLib udev)
     libappindicator
+    libsecret
   ];
 
   unpackPhase = ''
