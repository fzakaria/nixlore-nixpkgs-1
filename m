From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladspaPlugins: fix cross build
Date: Tue, 14 Jan 2025 19:19:50 +0000
Message-ID: <373046.c2590922156@nixpkgs.nixlore.dev>
In-Reply-To: <373046@nixpkgs.nixlore.dev>
References: <373046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373046#issuecomment-2590922156
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373046`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- jamin

  :white_check_mark: 25 packages built:

- flowblade
- hikounomizu
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.mlt (qt6Packages.mlt)
- kdePackages.mlt.dev (qt6Packages.mlt.dev)
- krita
- krita-plugin-gmic
- ladspaPlugins
- libsForQt5.kdenlive (plasma5Packages.kdenlive)
- libsForQt5.mlt (plasma5Packages.mlt)
- libsForQt5.mlt.dev (plasma5Packages.mlt.dev)
- mlt
- mlt.dev
- python312Packages.mlt
- python312Packages.mlt.dev
- python313Packages.mlt
- python313Packages.mlt.dev
- qtractor
- rosegarden
- shotcut
- synfigstudio
- xsynth_dssi

jamin is already broken on master https://hydra.nixos.org/build/283847872
