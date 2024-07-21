From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS-Studio + decklink + blackmagic-desktop-video does not display Intensity Pro 4k.
Date: Sun, 21 Jul 2024 15:33:05 +0000
Message-ID: <328925.c2241680253@nixpkgs.nixlore.dev>
In-Reply-To: <328925@nixpkgs.nixlore.dev>
References: <328925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328925#issuecomment-2241680253
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the last time I unplugged my cables and plugged them back in, I accidentally plugged the HDMI into the output-port.

Hey, at least you remembered. I probably would've kept searching for a software fix for much longer 😅

I plan on adding the functionality to `wrapOBS` soon-ish (definitely in time for the 24.11 release), or modifying `blackmagic-desktop-video` so that the package can be included in the plugins list. I only recently assumed maintainership for these packages after the previous maintainer left the project, so right now I'm just focused on ensuring that everything works smoothly for everyone, but so far things look good.
