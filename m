From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: decklink: enabling kernel module causes freezes in firefox + obs
Date: Thu, 25 Jan 2024 09:43:15 +0000
Message-ID: <283669.c1909767100@nixpkgs.nixlore.dev>
In-Reply-To: <283669@nixpkgs.nixlore.dev>
References: <283669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283669#issuecomment-1909767100
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, weird. I don't have access to a Quad HDMI at the moment, but i'll try to reproduce it with my DeckLink Mini Recorder as well as my UltraStudio Recorder.
I would guess that it might be related to the sound issues that the decklink driver sometimes causes; does sound still work as usual on your system (while Firefox hangs)?

also, side note: I'll try to get the latest version of the decklink driver merged finally, that might also be causing issues.
