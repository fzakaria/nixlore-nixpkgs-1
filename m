From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] signal-desktop-apple-emoji: init at 7.47.0
Date: Sun, 29 Sep 2024 10:32:13 +0000
Message-ID: <345265.patch.caa514bb5e5b@nixpkgs.nixlore.dev>
In-Reply-To: <345265@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265/commits/caa514bb5e5b0a57369019c5b9429dda56d03f3f
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop-apple-emoji/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/si/signal-desktop-apple-emoji/package.nix

diff --git a/pkgs/by-name/si/signal-desktop-apple-emoji/package.nix b/pkgs/by-name/si/signal-desktop-apple-emoji/package.nix
new file mode 100644
index 000000000000..39dd03df8a2f
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop-apple-emoji/package.nix
@@ -0,0 +1 @@
+{ signal-desktop-bin }: signal-desktop-bin.override { withUnfree = true; }
