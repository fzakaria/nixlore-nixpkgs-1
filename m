From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OpenSUSE patched KDE Firefox
Date: Wed, 01 Nov 2023 03:17:44 +0000
Message-ID: <264491.c1788343117@nixpkgs.nixlore.dev>
In-Reply-To: <264491@nixpkgs.nixlore.dev>
References: <264491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264491#issuecomment-1788343117
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do:
```nix
xdg.portal = {
  enable = true;
  extraPortals = with pkgs; [ xdg-desktop-portal-kde ];
};
```
