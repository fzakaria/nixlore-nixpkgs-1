From: "alecandido" <alecandido@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prevent Brave browser to request autoupdate
Date: Thu, 15 Feb 2024 11:30:32 +0000
Message-ID: <289020.c1945909122@nixpkgs.nixlore.dev>
In-Reply-To: <289020@nixpkgs.nixlore.dev>
References: <289020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289020#issuecomment-1945909122
X-GitHub-Login: alecandido
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, this is much less relevant, but all icons are missing from the package.

```
❯ ls -T
.
├── appdata
│  └── brave-browser.appdata.xml
├── applications
│  └── brave-browser.desktop
├── doc
│  └── brave-browser
│     └── changelog.gz
├── gnome-control-center
│  └── default-apps
│     └── brave-browser.xml
├── icons
│  └── hicolor
│     ├── 16x16
│     │  └── apps
│     │     └── brave-browser.png -> ../../../../../opt/brave.com/brave/product_logo_16.png
│     ├── 24x24
│     │  └── apps
│     │     └── brave-browser.png -> ../../../../../opt/brave.com/brave/product_logo_24.png
│     ├── 32x32
│     │  └── apps
│     │     └── brave-browser.png -> ../../../../../opt/brave.com/brave/product_logo_32.png
│     ├── 48x48
│     │  └── apps
│     │     └── brave-browser.png -> ../../../../../opt/brave.com/brave/product_logo_48.png
│     ├── 64x64
│     │  └── apps
│     │     └── brave-browser.png -> ../../../../../opt/brave.com/brave/product_logo_64.png
│     ├── 128x128
│     │  └── apps
│     │     └── brave-browser.png -> ../../../../../opt/brave.com/brave/product_logo_128.png
│     └── 256x256
│        └── apps
│           └── brave-browser.png -> ../../../../../opt/brave.com/brave/product_logo_256.png
├── man
│  └── man1
│     ├── brave-browser-stable.1.gz
│     └── brave-browser.1.gz -> brave-browser-stable.1.gz
└── menu
   └── brave-browser.menu
```
