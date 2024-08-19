From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/streamcontroller: init, streamcontroller: init at 1.5.0-beta.6-unstable-2024-08-13, pythonPackages.usb-monitor: init at 1.21
Date: Mon, 19 Aug 2024 17:54:49 +0000
Message-ID: <335545.c2297122362@nixpkgs.nixlore.dev>
In-Reply-To: <335545@nixpkgs.nixlore.dev>
References: <335545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335545#issuecomment-2297122362
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The app starts but doesn't detect my Streamdeck Neo

Looks like it's not supported yet https://github.com/StreamController/StreamController/issues/141 https://github.com/abcminiuser/python-elgato-streamdeck/issues/140, but someone has created a PR in `python-elgato-streamdeck` so hopefully it will be supported soon.

> Whats the correct way to test a new module option from a PR? I imagine I would need to do that in order to have all the udev rules set up correctly. I have flake based [config](https://github.com/ciferkey/NixOS-Config/blob/master/nixos/configuration.nix).

Clone nixpkgs and this PR, rebase it onto `nixos-unstable` branch, and follow https://nixos.asia/en/tips/local-flake-input to use local nixpkgs folder as nixpkgs. Alternative if you are OK with using master branch you can also try `github:NixOS/nixpkgs/refs/pull/335545/merge` or `github:NixOS/nixpkgs/refs/pull/335545/head`.
