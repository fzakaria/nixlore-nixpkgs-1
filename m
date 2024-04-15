From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 18:18:12 +0000
Message-ID: <303846.c2057534331@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#issuecomment-2057534331
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@appsforartists the color of the leds no longer changes due to the playstation driver, the top buttons of the ally are start select

@pbek hhd fixes the bottom buttons of the ally to be guide and xbox + a in legacy mode (which opens the side menu in steam). However in the new version if you launch gamescope, it will detect that and connect to the X11 socket and send the command to open the side menu directly.

As for controlling the leds, if steam launches in the Deck UI, it will take control of them and change their colors, also allow setting them in the settings. In the legion go, the leds persist across reboots, in other devices they reset every boot. So if steam is not running you lose LED control for now.

A UI for the LEDs is planned.
