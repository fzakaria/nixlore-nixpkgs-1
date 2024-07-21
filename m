From: "vertiKarl" <vertiKarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS-Studio + decklink + blackmagic-desktop-video does not display Intensity Pro 4k.
Date: Sun, 21 Jul 2024 15:06:44 +0000
Message-ID: <328925.c2241644446@nixpkgs.nixlore.dev>
In-Reply-To: <328925@nixpkgs.nixlore.dev>
References: <328925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328925#issuecomment-2241644446
X-GitHub-Login: vertiKarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I knew it was something simple! Thank you so much for the in-depth and quick response on a Sunday!

I did just copy my obs settings from Arch on which the "auto-mode" worked and I now know why even with the library path it didn't work... the last time I unplugged my cables and plugged them back in, I accidentally plugged the HDMI into the output-port. 🤦‍♂️ (It doesn't help that Blackmagic didn't even label them on the hardware)

It now works even with auto mode! Feel free to close the issue.

Though I wish I could use this override with the wrapOBS function to also use other plugins like obs-vkcapture which I need. Is that possible without breaking it completely up into a seperate package? I don't really mind recompiling obs every update.
