From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: 2.1.2 -> 2.1.3
Date: Wed, 17 Jul 2024 05:10:09 +0000
Message-ID: <326651.r2181891661@nixpkgs.nixlore.dev>
In-Reply-To: <326651@nixpkgs.nixlore.dev>
References: <326651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326651#pullrequestreview-2181891661
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 326651` run on x86_64-linux [1](https://github.com/Mic92/ni)

  1 package failed to build:

- wordlists

  34 packages built:

- git-credential-manager
- hollywood
- krunner-pass
- memo
- pass
- pass-nodmenu
- pass-secret-service
- pass-secret-service.dist
- pass-wayland
- passExtensions.pass-audit
- passExtensions.pass-audit.dist
- passExtensions.pass-audit.man
- passExtensions.pass-import
- passExtensions.pass-import.dist
- passage
- passff-host
- pypass (python312Packages.pypass)
- pypass.dist (python312Packages.pypass.dist)
- python311Packages.bundlewrap-pass
- python311Packages.bundlewrap-pass.dist
- python311Packages.keyring-pass
- python311Packages.keyring-pass.dist
- python311Packages.pypass
- python311Packages.pypass.dist
- python312Packages.bundlewrap-pass
- python312Packages.bundlewrap-pass.dist
- python312Packages.keyring-pass
- python312Packages.keyring-pass.dist
- qtpass
- rofi-pass
- rofi-pass-wayland
- tessen
- tree
- wofi-pass

Built & tested.

The `wordlists` derivation fails to build on `master` as well.

Reviewed-by: mattpolzin <mattpolzin@users.noreply.github.com>
