From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli and swagger-cli (nodejs: noBrokenSymlinks)
Date: Fri, 07 Feb 2025 23:41:10 +0000
Message-ID: <380227.c2644331593@nixpkgs.nixlore.dev>
In-Reply-To: <380227@nixpkgs.nixlore.dev>
References: <380227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380227#issuecomment-2644331593
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting something extremely similar trying to build Tela icon theme
```
[1/0/18 built] building tela-icon-theme-2024-09-04 (fixupPhase): ERROR: noBrokenSymlinks: the symlink /nix/store/wy7lkn949m2by3pxym743m5vnyk17mdr-tela-icon-theme-2024-09-04/share/icons/Tela-green-light/24/panel/org.xfce.panel.showdesktop.svg points to a missing target /nix/store/wy7lkn949m2by3pxym743m5vnyk17mdr-tela-icon-theme-2024-09-04/share/icons/Tela-green-light/24/panel/user-desktop.svg
```

Edit: used it as excuse to change my icon theme :P
