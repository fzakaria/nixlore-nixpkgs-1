From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Thu, 30 May 2024 15:33:03 +0000
Message-ID: <315874.c2139962149@nixpkgs.nixlore.dev>
In-Reply-To: <315874@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#issuecomment-2139962149
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have some tips for reproducing this? Keyring unlocks fine for me on 46.

I am not actually using GNOME 46. My setup is Hyprland window manager with a set of GNOME packages.
Keyrings are not automatically unlocked for me and I have to do that manually unless I use this option.

I assume it works on GNOME 46 as gnome-shell utilises other mechanism (not controlled by these options), to unlock the keyring. And if users are not on GNOME DE, it does not work.

Other users on NixOS discourse have noticed this issue as well. See https://discourse.nixos.org/t/login-keyring-did-not-get-unlocked-hyprland/40869/11
