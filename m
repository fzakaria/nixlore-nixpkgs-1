From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6 lock-screen: virtual keyboard not working
Date: Mon, 25 Nov 2024 07:18:44 +0000
Message-ID: <303526.c2497050295@nixpkgs.nixlore.dev>
In-Reply-To: <303526@nixpkgs.nixlore.dev>
References: <303526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303526#issuecomment-2497050295
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Desktop (wayland)**:

qtvirtualkeyboard doesn't open for me at all on lock screen or anywhere else, but that maybe because I have a physical keyboard attached.

There are a few copies of it in the /nix/store i.e. `/nix/store/x4b2g5qsqaglszdblqgwn5z0s0gvj0rn-qtvirtualkeyboard-6.8.0` and `System Settings` -> `Virtual Keyboard` is set to `IBus Wayland`

**SteamDeck (wayland)**:

In Deck mode, I get `maliit-keyboard`, it looks just like SteamOS & works perfectly.

On the KDE Plasma6 lock screen, I get `qtvirtualkeyboard`, if I use the touch screen I can enter a password, if I use the touchpad to move the pointer I'm lucky if it will let me click on one letter of my password before it disappears until the machine is sleep cycled (sometimes) or re-locked (using a physical keyboard to unlock).

On an unlocked Plasma6 Desktop, I can't get any virtualkeyboard to appear at all either with Steam running (which seems to capture the deck controls) or without Steam running where touchpad works as a mouse (Steam +X doesn't work).

Idk if it's a skill issue on my part (misconfiguration), but I miss being able to use mailit everywhere on the desktop and not having steam hog the controls while it's running.
 
 `System Settings` -> `Virtual Keyboard` is set to `Maliit` (`IBus Wayland` also exists)
 
https://github.com/user-attachments/assets/fca72757-49b5-4b6b-9e4c-563a217823e5
