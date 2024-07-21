From: "AlexLJordan" <AlexLJordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify failed to start
Date: Sun, 21 Jul 2024 14:00:23 +0000
Message-ID: <316216.c2241621543@nixpkgs.nixlore.dev>
In-Reply-To: <316216@nixpkgs.nixlore.dev>
References: <316216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316216#issuecomment-2241621543
X-GitHub-Login: AlexLJordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I just **tried the absolute newest master commit** and nothing changed from my description above. 

My window takes ages to appear, and then it's just empty.


```
$ NIXPKGS_ALLOW_UNFREE=1 nix shell --impure github:NixOS/nixpkgs#spotify
$ spotify
did not find extension DRI_Mesa version 2
did not find extension DRI_IMAGE_DRIVER version 2
failed to bind extensions
did not find extension DRI_Mesa version 2
did not find extension DRI_IMAGE_DRIVER version 2
failed to bind extensions
did not find extension DRI_Mesa version 2
did not find extension DRI_SWRast version 5
failed to bind extensions
^C
^C
zsh: segmentation fault (core dumped)  spotify
```

I don't know what to do now. Is there any way to use GDB or something to get a better look at what's happening?

As far as I know this only started after I switched to 24.05 and with it to KDE Plasma 6.

Please, somebody help :(
