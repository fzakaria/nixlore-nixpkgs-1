From: "starkipraggy" <starkipraggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The KDE 6(.1) package lacks an option to set the default keyboard layout
Date: Tue, 04 Mar 2025 00:58:45 +0000
Message-ID: <335268.c2695913966@nixpkgs.nixlore.dev>
In-Reply-To: <335268@nixpkgs.nixlore.dev>
References: <335268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335268#issuecomment-2695913966
X-GitHub-Login: starkipraggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely you're on Wayland so the X keyboard settings don't work. In Wayland I believe the keyboard layout settings are delegated to the individual WMs so KDE is supposed to provide the setting. There doesn't seem to be any documentation yet on the KDE end to set keyboard layout using a file so right now I'm setting it through GUI. Hopefully someone with more KDE knowledge comes along and makes an option.

EDIT: found the file, it's `~/.config/kxkbrc`.
