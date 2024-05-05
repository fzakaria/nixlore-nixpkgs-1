From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TETR.IO (PLUS) - "WebGL crashes" when showing tooltips
Date: Sun, 05 May 2024 18:26:31 +0000
Message-ID: <309293.c2094904128@nixpkgs.nixlore.dev>
In-Reply-To: <309293@nixpkgs.nixlore.dev>
References: <309293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309293#issuecomment-2094904128
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New info: After a laptop suspend (which I'm not sure if is relevant but it still happened), my modified v9 [tetrio_flatpak](https://github.com/axtloss/tetrio_flatpak) behaves in the same way as the one in the NixOS unstable repo (but slightly faster): https://files.catbox.moe/irtche.mp4 (which, btw, there's the dev console. kinda important)

I set up an Ubuntu 23.03 VM (amd64) to see if it would also happen there with the [official TETR.IO v9 .deb](https://tetr.io/about/desktop/builds/9/TETR.IO%20Setup.deb) and my modified v9 [tetrio_flatpak](https://github.com/axtloss/tetrio_flatpak). Both work fine under the VM: https://files.catbox.moe/uqrlpm.mp4

So I think we can conclude that it's NixOS that has problems with TETR.IO v9? I'll keep the issue open 

###### (speaking of [tetrio_flatpak](https://github.com/axtloss/tetrio_flatpak) i should probably open a pull request there to update to v9, now that we know that it's not broken)
