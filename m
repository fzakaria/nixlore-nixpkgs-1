From: "Hyffer" <Hyffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Settings no longer shows the Remote Desktop settings
Date: Mon, 19 Jan 2026 08:42:37 +0000
Message-ID: <361163.c3767120932@nixpkgs.nixlore.dev>
In-Reply-To: <361163@nixpkgs.nixlore.dev>
References: <361163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361163#issuecomment-3767120932
X-GitHub-Login: Hyffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am unable to set up remote _login_ (headless multi-user) but remote _assistance_ (connecting to a runnnig GNOME session) works as described in [gnome-remote-desktop's README](https://gitlab.gnome.org/GNOME/gnome-remote-desktop/-/blob/0040410bfaf197eeb43d02b641bdaab3253994ac/README.md) with current nixos-unstable:

I managed to setup *Headless multi user remote login* on NixOS 25.11.20260117.72ac591 (Xantusia) with GNOME 49.2, by following instructions from [nixos wiki of Remote_Desktop (section GNOME_RDP)](https://wiki.nixos.org/wiki/Remote_Desktop#GNOME_RDP) and [gnome-remote-desktop README (section Headless multi user remote login)](https://gitlab.gnome.org/GNOME/gnome-remote-desktop#headless-multi-user-remote-login).

And "Remote Desktop" setting shows up in system setting **from a remote desktop connection**. Because my machine is far away so I can only turn on remote desktop first, then connect to desktop. I cannot verify if that setting is still presented when remote desktop is off, if it matters.

https://github.com/user-attachments/assets/c3a5c783-c130-4e14-bb93-13c87169d27d

https://github.com/user-attachments/assets/38fd04d2-fc89-4f8c-9f5f-26b674cc4b10
