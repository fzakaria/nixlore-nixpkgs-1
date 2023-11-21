From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/systemd: Mark down the options description
Date: Tue, 21 Nov 2023 16:51:40 +0000
Message-ID: <268997.patch.744b456b49d7@nixpkgs.nixlore.dev>
In-Reply-To: <268997@nixpkgs.nixlore.dev>
References: <268997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268997/commits/744b456b49d7a4a723af649659fb3705372fe9f0
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 6a175af7dee9..87333999313e 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -229,8 +229,9 @@ in
       type = systemdUtils.types.mounts;
       description = ''
         Definition of systemd mount units; see {manpage}`systemd.mount(5)`.
-        This is a list instead of an attrSet, because systemd mandates the names to be derived from
-        the 'where' attribute.
+
+        This is a list instead of an attrSet, because systemd mandates
+        the names to be derived from the `where` attribute.
       '';
     };
 
@@ -374,7 +375,7 @@ in
       example = "/dev/watchdog";
       description = ''
         The path to a hardware watchdog device which will be managed by systemd.
-        If not specified, systemd will default to /dev/watchdog.
+        If not specified, systemd will default to `/dev/watchdog`.
       '';
     };
 
@@ -411,7 +412,7 @@ in
       default = null;
       example = "10m";
       description = ''
-        The amount of time which can elapse when kexec is being executed before
+        The amount of time which can elapse when `kexec` is being executed before
         a watchdog hardware device will automatically reboot the system. This
         option should only be enabled if `reloadTime` is also enabled;
         see {manpage}`kexec(8)`.
