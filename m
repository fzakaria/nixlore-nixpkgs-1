From: "Xnyle" <Xnyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with ALSA when enabled via PipeWire
Date: Sun, 15 Jun 2025 11:28:58 +0000
Message-ID: <330606.c2973682250@nixpkgs.nixlore.dev>
In-Reply-To: <330606@nixpkgs.nixlore.dev>
References: <330606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330606#issuecomment-2973682250
X-GitHub-Login: Xnyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a related problem but rather with the "state" of the card itself.

Using Pipewire after every reboot the only profiles available for my card are Stereo when it is actually a 6 channel card.

I can then go to alsamixer, select the hw device (not the wireplumber "virtual device") and then change channels to 6.

After that nothing happens but upon restarting wireplumber I get a completely different node/device which then has a 5.1 profile.
See also https://discourse.nixos.org/t/help-me-understand-no-surround-sound-profile/65637/2

Since it is now discouraged ans also broken to use hardware.alsa.enablePersistence

How in the name of the great FSM is the hw card supposed to get configured in a way alsamixer would do but with pipewire/wireplumber means?
