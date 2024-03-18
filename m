From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5.settings.InputMethod Declarative Configuration not working
Date: Mon, 18 Mar 2024 03:46:23 +0000
Message-ID: <296703.c2002876393@nixpkgs.nixlore.dev>
In-Reply-To: <296703@nixpkgs.nixlore.dev>
References: <296703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296703#issuecomment-2002876393
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your quick and extensive answer @Vonfry . I just tried to locate the files in the fresh VM but it seems like the folder `/run/current-system/sw/etc/xdg/fcitx5/` doesn't exist.

![image](https://github.com/NixOS/nixpkgs/assets/7414843/b879f2b8-67b1-4f54-a595-7173cd2f9d36)

The VM has the following value for `XDG_CONFIG_DIRS`:
![image](https://github.com/NixOS/nixpkgs/assets/7414843/4163832e-789d-41ac-bc96-fdf741f1ae3c)
 

In regards to the configuration file, I initially generated the config file using `fcitx5-configtool` and then turned it into a nix expression. 

**My intuition is that this has something to do with language packs, rather than fcitx. When I try to add a Swiss German layout as an Off input method to fcitx, it doesn't let me. Only english keyboard layouts are listed as an option. Do you know what might cause this?**
EDIT: Unlike on my normal desktop system, Swiss German only appears as an applicable layout to add to fcitx when I uncheck "Only Show Current Language".
