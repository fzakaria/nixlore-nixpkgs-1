From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi firmware fails to load with error -2
Date: Wed, 29 Nov 2023 20:16:56 +0000
Message-ID: <271020.c1832638245@nixpkgs.nixlore.dev>
In-Reply-To: <271020@nixpkgs.nixlore.dev>
References: <271020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271020#issuecomment-1832638245
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, seems like I accidentally removed `hardware.enableRedistributableFirmware = true;` from `/etc/nixos/hardware-configuration.nix`
