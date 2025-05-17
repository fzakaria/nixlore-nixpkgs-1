From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clamsmtp: drop
Date: Sat, 17 May 2025 17:58:54 +0000
Message-ID: <408043.r2848364226@nixpkgs.nixlore.dev>
In-Reply-To: <408043@nixpkgs.nixlore.dev>
References: <408043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408043#pullrequestreview-2848364226
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/nixos/doc/manual/release-notes/rl-1803.section.md b/nixos/doc/manual/release-notes/rl-1803.section.md
index ecf5757bae6c..c947a565b1d5 100644
--- a/nixos/doc/manual/release-notes/rl-1803.section.md
+++ b/nixos/doc/manual/release-notes/rl-1803.section.md
@@ -80,8 +80,6 @@ The following new services were added since the last release:
 
 - `./services/hardware/usbmuxd.nix`
 
-- `./services/mail/clamsmtp.nix`
-
 - `./services/mail/dkimproxy-out.nix`
 
 - `./services/mail/pfix-srsd.nix`
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 283d022293c5..fc9849ad37ad 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -713,7 +713,6 @@
   ./services/logging/ulogd.nix
   ./services/logging/vector.nix
   ./services/mail/automx2.nix
-  ./services/mail/clamsmtp.nix
   ./services/mail/cyrus-imap.nix
   ./services/mail/davmail.nix
   ./services/mail/dkimproxy-out.nix
```
