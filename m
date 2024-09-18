From: "FilipeS0usa" <FilipeS0usa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Wed, 18 Sep 2024 23:12:47 +0000
Message-ID: <327982.c2359607803@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2359607803
X-GitHub-Login: FilipeS0usa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone wants to use zen-browser while the nix package is not developed and deployed, you can use flatpak. I put it running in no time. Just install flatpak on your nixos ([documentation](https://nixos.wiki/wiki/Flatpak)). 

Here is an [example](https://github.com/FilipeS0usa/MyNixOS/blob/main/modules/nixos/services/flatpak.nix) on how to implement flatpak in nixos.

Then do the following command:
```bash
flatpak install flathub io.github.zen_browser.zen
```
After installing you can logout and log back in. And you should have ZenBrowser on your system.

PS: Reminder that this is just a workaround while the package is not done.
