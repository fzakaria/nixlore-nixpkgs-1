From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 09:34:26 +0000
Message-ID: <286522.c1970748415@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1970748415
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That sounds unlikely. What do you mean by "broke your system", exactly?

SDDM appears, I logged in, but plasma 6 didn't start.
```
фев 29 11:52:43 sunderPC plasmashell[2172]: kde.plasmashell: Aborting shell load: The activity manager daemon (kactivitymanagerd) is not running.
фев 29 11:52:43 sunderPC plasmashell[2172]: kde.plasmashell: If this Plasma has been installed into a custom prefix, verify that its D-Bus services dir is known to the system for the daemon to be activatable.
```

```
фев 29 11:52:43 sunderPC kconf_update[2341]: kf.config.kconf_update: /etc/profiles/per-user/sunder/share/kconf_update/breezehighcontrasttobreezedark.upd defined Version=5 but Version=6 was expected
фев 29 11:52:43 sunderPC systemd[1925]: app-firewall\x2dapplet@autostart.service: Main process exited, code=exited, status=1/FAILURE
фев 29 11:52:43 sunderPC kconf_update[2341]: kf.config.kconf_update: /etc/profiles/per-user/sunder/share/kconf_update/breezetobreezeclassic.upd defined Version=5 but Version=6 was expected
фев 29 11:52:43 sunderPC systemd[1925]: app-firewall\x2dapplet@autostart.service: Failed with result 'exit-code'.
фев 29 11:52:43 sunderPC kconf_update[2341]: kf.config.kconf_update: /etc/profiles/per-user/sunder/share/kconf_update/breezetobreezelight.upd defined Version=5 but Version=6 was expected
фев 29 11:52:43 sunderPC kconf_update[2341]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/ark.upd defined Version=5 but Version=6 was expected
фев 29 11:52:43 sunderPC kconf_update[2341]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/breezehighcontrasttobreezedark.upd defined Version=5 but Version=6 was expected
фев 29 11:52:43 sunderPC kconf_update[2341]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/breezetobreezeclassic.upd defined Version=5 but Version=6 was expected
фев 29 11:52:43 sunderPC kconf_update[2341]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/breezetobreezelight.upd defined Version=5 but Version=6 was expected
фев 29 11:52:43 sunderPC kconf_update[2341]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/dolphin_detailsmodesettings.upd defined Version=5 but Version=6 was expected
фев 29 11:52:43 sunderPC kconf_update[2341]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/gtkconfig.upd defined Version=5 but Version=6 was expected
фев 29 11:52:43 sunderPC kconf_update[2341]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/konsole.upd defined Version=5 but Version=6 was expected
фев 29 11:52:43 sunderPC kconf_update[2341]: kf.config.kconf_update: /run/current-system/sw/share/kconf_update/okular.upd defined Version=5 but Version=6 was expected
```

So i just boot to previous configuration and reset theme settings.
