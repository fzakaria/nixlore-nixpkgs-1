From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: missing themes
Date: Wed, 16 Apr 2025 15:40:07 +0000
Message-ID: <399246.c2809983081@nixpkgs.nixlore.dev>
In-Reply-To: <399246@nixpkgs.nixlore.dev>
References: <399246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399246#issuecomment-2809983081
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I see them in the derivation output and available from the application...

```bash
tree result/
 result
├──  bin
│   └──  btop
└──  share
    ├──  applications
    │   └──  btop.desktop
    ├──  btop
    │   └──  themes
    │       ├──  adapta.theme
    │       ├──  adwaita.theme
    │       ├──  ayu.theme
    │       ├──  dracula.theme
    │       ├──  dusklight.theme
    │       ├──  elementarish.theme
    │       ├──  everforest-dark-hard.theme
    │       ├──  everforest-dark-medium.theme
    │       ├──  flat-remix-light.theme
    │       ├──  flat-remix.theme
    │       ├──  greyscale.theme
    │       ├──  gruvbox_dark.theme
    │       ├──  gruvbox_dark_v2.theme
    │       ├──  gruvbox_light.theme
    │       ├──  gruvbox_material_dark.theme
    │       ├──  horizon.theme
    │       ├──  HotPurpleTrafficLight.theme
    │       ├──  kyli0x.theme
    │       ├──  matcha-dark-sea.theme
    │       ├──  monokai.theme
    │       ├──  night-owl.theme
    │       ├──  nord.theme
    │       ├──  onedark.theme
    │       ├──  paper.theme
    │       ├──  phoenix-night.theme
    │       ├──  solarized_dark.theme
    │       ├──  solarized_light.theme
    │       ├──  tokyo-night.theme
    │       ├──  tokyo-storm.theme
    │       ├──  tomorrow-night.theme
    │       └──  whiteout.theme
    └──  icons
        └──  hicolor
            ├──  48x48
            │   └──  apps
            │       └──  btop.png
            └──  scalable
                └──  apps
                    └── 󰕙 btop.svg
```

![Image](https://github.com/user-attachments/assets/274dabf6-91b3-4f8c-9e8e-70830ef3c4e4)
