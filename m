From: "amatrelan" <amatrelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify Permission denied error
Date: Wed, 24 Apr 2024 18:04:35 +0000
Message-ID: <296942.c2075536202@nixpkgs.nixlore.dev>
In-Reply-To: <296942@nixpkgs.nixlore.dev>
References: <296942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296942#issuecomment-2075536202
X-GitHub-Login: amatrelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what fixed this for me, might be same as was with `Hyprland` that `/usr/share` rights was so that only root could touch that folder, so made it to `777` (bad idea) but now works on me.
