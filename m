From: "JakobSuppan" <JakobSuppan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Davinci-Resolve-Studio: Add udev rule for hardware dongle
Date: Sat, 14 Dec 2024 09:42:31 +0000
Message-ID: <364646.c2543026874@nixpkgs.nixlore.dev>
In-Reply-To: <364646@nixpkgs.nixlore.dev>
References: <364646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364646#issuecomment-2543026874
X-GitHub-Login: JakobSuppan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found the udev rules to be in ${pkgs.davinci-resolve-studio}/share/etc/udev/rules.d
maybe we could get an option to add our own devices with their product id / vendor id (more flexibility)
@httpdev you could try looking there to see if your device is listed
