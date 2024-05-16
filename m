From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everdo: init at 1.9.0
Date: Thu, 16 May 2024 11:36:26 +0000
Message-ID: <311934.c2114989111@nixpkgs.nixlore.dev>
In-Reply-To: <311934@nixpkgs.nixlore.dev>
References: <311934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311934#issuecomment-2114989111
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chewblacka Since the App image already had a desktop item & an icon I patched using the `extraInstallCommands` step. 

Let me know if it's ok, or if I should ditch completely and using the `desktopItem` options

Additional infos:
```
> nix build .#everdo
> tree result/
 result
├──  bin
│  └──  everdo -> /nix/store/fjg0i7k0vhyda62lcvb4wdh302h9p2wg-everdo-1.9.0-bwrap
└──  share
   ├──  applications
   │  └──  everdo.desktop
   └──  icons
      └──  hicolor
         ├──  32x32
         │  └──  apps
         │     └──  everdo.png
         ├──  64x64
         │  └──  apps
         │     └──  everdo.png
         ├──  128x128
         │  └──  apps
         │     └──  everdo.png
         ├──  256x256
         │  └──  apps
         │     └──  everdo.png
         ├──  512x512
         │  └──  apps
         │     └──  everdo.png
         └──  1024x1024
            └──  apps
               └──  everdo.png
```
