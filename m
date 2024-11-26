From: "darinkishore" <darinkishore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland: Default Invalid Session Entry
Date: Tue, 26 Nov 2024 19:27:58 +0000
Message-ID: <355912.c2501756871@nixpkgs.nixlore.dev>
In-Reply-To: <355912@nixpkgs.nixlore.dev>
References: <355912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355912#issuecomment-2501756871
X-GitHub-Login: darinkishore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone else experiencing this issue:

programs.hyprland.withUWSM  = true;

and in home manager, make sure you disable systemd
wayland.windowManager.hyprland.systemd.enable = false;


my hyprland launched, but was super buggy, graphics were broken, and all sorts of other errors.

setting these two things fixed it.

hope it saves somebody an hour or two.
