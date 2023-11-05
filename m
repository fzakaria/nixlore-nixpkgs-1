From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpiod: 2.0.2 -> 2.1
Date: Sun, 05 Nov 2023 20:26:15 +0000
Message-ID: <265707.r1714050315@nixpkgs.nixlore.dev>
In-Reply-To: <265707@nixpkgs.nixlore.dev>
References: <265707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265707#pullrequestreview-1714050315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/265707

1 package failed to build:
flashrom-stable

20 packages built:
gcfflasher home-assistant-component-tests.homeassistant_green home-assistant-component-tests.homeassistant_hardware home-assistant-component-tests.homeassistant_sky_connect home-assistant-component-tests.homeassistant_yellow home-assistant-component-tests.otbr home-assistant-component-tests.zha libgpiod python310Packages.libgpiod python310Packages.libgpiod.dist python310Packages.rpi-gpio2 python310Packages.rpi-gpio2.dist python310Packages.universal-silabs-flasher python310Packages.universal-silabs-flasher.dist python311Packages.libgpiod python311Packages.libgpiod.dist python311Packages.rpi-gpio2 python311Packages.rpi-gpio2.dist python311Packages.universal-silabs-flasher python311Packages.universal-silabs-flasher.dist
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
