From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub, Attempt to free invalid pointer
Date: Thu, 28 Dec 2023 21:27:22 +0000
Message-ID: <275213.c1871500130@nixpkgs.nixlore.dev>
In-Reply-To: <275213@nixpkgs.nixlore.dev>
References: <275213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275213#issuecomment-1871500130
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, we can ignore that crash for now.

If the font rendering issue is in the player, I feel like that might be something that needs to be fixed in the game itself.

I'm not sure if we should edit the `unityhub` package to include the workaround, #271483 still hasn't been closed with a fix to the steam derivation, so perhaps we should continue to wait to see how they resolve this.
