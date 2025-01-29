From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: fix indentation of extraConfig
Date: Wed, 29 Jan 2025 12:56:46 +0000
Message-ID: <377482.r2580957340@nixpkgs.nixlore.dev>
In-Reply-To: <377482@nixpkgs.nixlore.dev>
References: <377482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377482#pullrequestreview-2580957340
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `nixosTests.wpa_supplicant.basic`:
```patch
--- before	2025-01-29 13:55:29.681629009 +0100
+++ after	2025-01-29 13:55:30.323630847 +0100
@@ -3,9 +3,8 @@
   key_mgmt=WPA-PSK
   psk="password"
   scan_ssid=1
-phase1="peaplabel=0"
-phase2="auth=MSCHAPV2"
-
+  phase1="peaplabel=0"
+  phase2="auth=MSCHAPV2"
 }
 
 ctrl_interface=/run/wpa_supplicant
```

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
