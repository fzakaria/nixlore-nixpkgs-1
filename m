From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Wed, 18 Oct 2023 16:25:31 +0000
Message-ID: <261857.c1768904971@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#issuecomment-1768904971
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat of a side note: if you are going to move towards a proper update mechanism, would it make sense to add an equivalent to `boot.loader.raspberryPi.firmwareConfig` again - i.e. some parameter that can append to `config.txt`?
Although I (hopefully) have my RPi LED customization sorted with device tree overlays, the dtparams approach was a lot more user friendly (and more widely documented if you search for a way to do it).
