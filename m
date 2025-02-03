From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Game "Lost But Found" has no audio
Date: Mon, 03 Feb 2025 19:25:51 +0000
Message-ID: <371413.c2631880466@nixpkgs.nixlore.dev>
In-Reply-To: <371413@nixpkgs.nixlore.dev>
References: <371413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371413#issuecomment-2631880466
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to add to this report to say I'm having a similar no audio device problem for No Man's Sky under NixOS and Steam.  I can confirm the game also has working sound under SteamOS on a Steam Deck and it had working sound on the same hardware where it is currently failing when I was running Debian previously.

No amount of changing the default sound card device (I have several on the system) via either pavucontrol or pwvucontrol seems to make any difference.  No audio output is ever created in Pipewire via any mechanism that is visible, even in qpwgraph.  I tried enabling PROTON_LOG=1 but didn't see anything particularly useful related to the sound device.  I also tried uninstalling and reinstalling the game under Steam to no avail.

Other Proton based games are running fine with sound on this same NixOS/Steam installation.  I've tried a few different Proton versions also, including GE, but it's like the game engine never attempts to even initialize the sound device in any way on my system now for whatever reason.
