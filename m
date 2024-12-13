From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts - complains about issue with steamwebhelper
Date: Fri, 13 Dec 2024 20:09:38 +0000
Message-ID: <362525.c2542225243@nixpkgs.nixlore.dev>
In-Reply-To: <362525@nixpkgs.nixlore.dev>
References: <362525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362525#issuecomment-2542225243
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue. I'm on 24.11 stable channel. Hyprland + nvidia. Installed steam from nixos module (not home-manager).

Restart didn't help. Updating to unstable didn't help. It doesn't work in sway too.

<pre>
Steam Runtime Launch Service: starting steam-runtime-launcher-service
Steam Runtime Launch Service: steam-runtime-launcher-service is running pid 6565
bus_name=com.steampowered.PressureVessel.LaunchAlongsideSteam
steamwebhelper.sh[6719]: === Fri 13 Dec 22:13:28 EET 2024 ===
steamwebhelper.sh[6719]: Starting steamwebhelper under bootstrap sniper steam runtime at ~/.local/share/Steam/ubuntu12_64/steam-runtime-sniper
steamwebhelper.sh[6898]: === Fri 13 Dec 22:13:38 EET 2024 ===
steamwebhelper.sh[6898]: Starting steamwebhelper under bootstrap sniper steam runtime at ~.local/share/Steam/ubuntu12_64/steam-runtime-sniper
src/steamUI/steamuisharedjscontroller.cpp (545) : Failed creating offscreen shared JS context
src/steamUI/steamuisharedjscontroller.cpp (545) : Failed creating offscreen shared JS context
12/13 22:13:40 Init: Installing breakpad exception handler for appid(steam)/version(1716584667)/tid(6430)
</pre>
