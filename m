From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gdm: Fix fingerprint auth rules
Date: Wed, 03 Jul 2024 17:32:39 +0000
Message-ID: <324347.c2206869883@nixpkgs.nixlore.dev>
In-Reply-To: <324347@nixpkgs.nixlore.dev>
References: <324347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324347#issuecomment-2206869883
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We introduced `gdm-password.enableGnomeKeyring` in #315874 as well, can we make its PAM config more in line with [upstream](https://gitlab.gnome.org/GNOME/gdm/-/blob/main/data/pam-arch/gdm-password.pam)? 
https://github.com/NixOS/nixpkgs/blob/6cb20d80466067bc39c00a02d28f866f0db05965/nixos/modules/services/x11/display-managers/gdm.nix#L304-L309
