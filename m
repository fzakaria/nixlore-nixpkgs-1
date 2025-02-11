From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak6-client: Prevents Audio Playback for other Applications
Date: Tue, 11 Feb 2025 16:06:22 +0000
Message-ID: <380970.c2651276674@nixpkgs.nixlore.dev>
In-Reply-To: <380970@nixpkgs.nixlore.dev>
References: <380970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380970#issuecomment-2651276674
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've done some more experimenting and think maybe the proper Audio libraries are simply missing at runtime.
> Just adding pipewire here didn't change anything, it can be left out again.

Correct, last I checked pipewire relies entirely on upstream libpulse for clients (or rather does not concern itself with the client side of things at all) and merely provides a fake pulseaudio server when the corresponding service is enabled.
