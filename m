From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Mon, 01 Apr 2024 18:56:12 +0000
Message-ID: <294641.c2030358663@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2030358663
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tymscar wondering if it's something with startup order -- can you try just restarting the service as
 `systemctl restart sunshine --user`
after you're completely in your desktop after a fresh boot and see if that makes a difference?

also, do you have `hardware.nvidia.modesetting` enabled? https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nvidia.modesetting might also be worth a shot.
