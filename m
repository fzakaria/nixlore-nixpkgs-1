From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] systemd: expose withNetworkd in passthru
Date: Mon, 17 Mar 2025 20:53:29 +0000
Message-ID: <390764.patch.ded63f105cbf@nixpkgs.nixlore.dev>
In-Reply-To: <390764@nixpkgs.nixlore.dev>
References: <390764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390764/commits/ded63f105cbf0685144f045c1b47e1828f3bdbf7
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 8abead4eeddc..b33a825aa1eb 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -883,6 +883,7 @@ stdenv.mkDerivation (finalAttrs: {
       withKmod
       withLocaled
       withMachined
+      withNetworkd
       withPortabled
       withTimedated
       withTpm2Tss
