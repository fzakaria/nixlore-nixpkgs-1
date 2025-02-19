From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Wed, 19 Feb 2025 12:53:32 +0000
Message-ID: <271442.c2668570917@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-2668570917
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to get the service's dynamic user to be able to access the Pulseaudio authentication cookie by allowing it to access the path stored in the PULSE_COOKIE environment variable, but I haven't succeeded in getting it to work so far.

Would it be acceptable to simply let squeezelite run by its own user, much like mpd does: https://github.com/NixOS/nixpkgs/blob/73cf49b8ad837ade2de76f87eb53fc85ed5d4680/nixos/modules/services/audio/mpd.nix#L248, rather than by a dynamic user?
