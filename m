From: "Alexander Tomokhov" <alexoundos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stalwart-mail: remove obsolete systemd directives
Date: Tue, 07 Nov 2023 17:02:08 +0000
Message-ID: <266095.patch.fb0f6d798afb@nixpkgs.nixlore.dev>
In-Reply-To: <266095@nixpkgs.nixlore.dev>
References: <266095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266095/commits/fb0f6d798afbb69a46c992c56fa530e2207eece3
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/stalwart-mail.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
index eb87d9f6f695..4c59803fd6e2 100644
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ b/nixos/modules/services/mail/stalwart-mail.nix
@@ -57,8 +57,6 @@ in {
         KillSignal = "SIGINT";
         Restart = "on-failure";
         RestartSec = 5;
-        StandardOutput = "syslog";
-        StandardError = "syslog";
         SyslogIdentifier = "stalwart-mail";
 
         DynamicUser = true;
