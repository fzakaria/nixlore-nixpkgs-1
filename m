From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Tue, 12 Nov 2024 02:27:36 +0000
Message-ID: <347651.c2469463458@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2469463458
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our current uwsm module implementation isn't great in this regard and we should fix that. That's for a separate issue though.

Question for @fufexan and @JohnRTitor do we want to support non-uwsm launch in our hyprland and hypridle modules?

I was thinking to allow it for Hyprland for those who don't want to commit to a fully systemd-managed setup but require it for the hypridle service because it cannot be implemented sensibly without. My reasoning is that if you don't want systemd user units for everything, you'd just launch hypridle from your hyprland start or something anyways.
