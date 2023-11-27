From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: 1.3.6 -> 1.3.8
Date: Mon, 27 Nov 2023 00:22:45 +0000
Message-ID: <269513.c1826956786@nixpkgs.nixlore.dev>
In-Reply-To: <269513@nixpkgs.nixlore.dev>
References: <269513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269513#issuecomment-1826956786
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gabyx:

> @amesgen : Do you know how to run this? I am in Wayland Swaz. Do you know if it needs `--no-sandbox`? In Ubuntu it works: But in NixOS So far the GUI does respond with saying my device is in Bootloader mode etc... Seems to be something with permissions?

A guess: Maybe you still need to enable the [udev rules](https://github.com/NixOS/nixpkgs/blob/e47087ddbed7b0dfe3783011ff6f0b576b12350c/pkgs/applications/misc/bazecor/default.nix#L35-L37)?
