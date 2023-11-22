From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package... Misconfiguration? usb-modeswitch-data
Date: Wed, 22 Nov 2023 21:51:35 +0000
Message-ID: <269113.c1823555478@nixpkgs.nixlore.dev>
In-Reply-To: <269113@nixpkgs.nixlore.dev>
References: <269113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269113#issuecomment-1823555478
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "Installing" packages on NixOS will only add them to PATH. For configuration you should use NixOS modules. Try this `hardware.usbWwan.enable = true;` for 23.05 and `hardware.usb-modeswitch.enable = true;` for 23.11/unstable

Why Wwan? In this case, it's for a USB steering wheel.
