From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.fastdotcom: init at 0.0.6
Date: Sat, 05 Jul 2025 23:03:55 +0000
Message-ID: <422613.rc2187816077@nixpkgs.nixlore.dev>
In-Reply-To: <422613.patch.927a5388ef39@nixpkgs.nixlore.dev>
References: <422613@nixpkgs.nixlore.dev> <422613.patch.927a5388ef39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422613#discussion_r2187816077
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix

Please run the `update-component-packages.py` script instead of doing this manually or you will miss component tests.

```patch
diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 9d886db89d45..c9f3d42ccfdd 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -7014,6 +7014,7 @@
     "facebook"
     "fail2ban"
     "fan"
+    "fastdotcom"
     "feedreader"
     "ffmpeg"
     "fibaro"
