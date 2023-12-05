From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard issues since upgrading to 23.11
Date: Tue, 05 Dec 2023 17:16:23 +0000
Message-ID: <271866.c1841262986@nixpkgs.nixlore.dev>
In-Reply-To: <271866@nixpkgs.nixlore.dev>
References: <271866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271866#issuecomment-1841262986
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I doubt it's related to #259891 or #264787: those are just renaming the XKB options.
> The [keymap.custom](https://hydra.nixos.org/job/nixos/release-23.11/nixos.tests.keymap.custom.x86_64-linux) test, which is using X.org, is passing, so it's likely a bug or breaking change in GNOME.
> GNOME breaking the XKB configuration does not really surprise me.

I had this behavior on KDE wayland and labwc (wayland). (I initially thought it was a KDE bug and switched to a different desktop, I wanted to switch to in any case.)

The comment you can see in my config, is just a comment that is left from a past configuration, when I used Gnome.
