From: "InSelfControll" <InSelfControll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 Plasma6 ISO is broken
Date: Tue, 10 Dec 2024 04:11:09 +0000
Message-ID: <363797.c2530253956@nixpkgs.nixlore.dev>
In-Reply-To: <363797@nixpkgs.nixlore.dev>
References: <363797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363797#issuecomment-2530253956
X-GitHub-Login: InSelfControll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot share logs from the installation.
The steps I share are the steps I did and encountered the issue.

I had to downgrade back to 24.05 because almost all the apps I use barely worked even Nvidia drivers and basic mounts of brtfs / ext4 drives.

I tried the last two isos of version 24.11 and both of them stuck on black screen like in the pic I shared.

On my main computer I successfully loaded the iso after 7 tries that it was stuck on black screen and after that I successfully got to the install screen and it also failed 7 times on the 8th time after I disabled ipv6 and replaced my DNS servers and reformatted the drive 7 times it decided to work but still ended with broken libs that were actually missing when the system booted so I couldn't stay on it and decided to downgrade.

It was a clean install all the times.
On vm the latest iso was stuck on black screen for over 30 minutes, when I tried with version 24.05 it booted in light speed to the installation and then into the OS.

https://channels.nixos.org/nixos-24.11/latest-nixos-plasma6-x86_64-linux.iso

https://releases.nixos.org/nixos/24.11/nixos-24.11.710486.4dc2fc4e62db/nixos-plasma6-24.11.710486.4dc2fc4e62db-x86_64-linux.iso
