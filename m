From: "DarkReaperBoy" <DarkReaperBoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2rayn: 7.4.1 -> 7.6.2
Date: Thu, 26 Dec 2024 08:26:46 +0000
Message-ID: <367858.c2562307199@nixpkgs.nixlore.dev>
In-Reply-To: <367858@nixpkgs.nixlore.dev>
References: <367858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367858#issuecomment-2562307199
X-GitHub-Login: DarkReaperBoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @aucub hello again, seems like in option setting -> v2rayn settings -> ticking "start on boot" wouldn't work on startup (have to manually open). note that nixpkgs didn't gave me the 7.4.1 so it might already be fixed in higher versions, i have to wait.
> 
> Please test it and be sure to delete ~/.config/autostart/v2rayN.desktop

i absolutely have no idea how to test it since i'm running 
```nix run github:aucub/nixpkgs/v2rayn#v2rayn```
for testing and can't boot with it.
