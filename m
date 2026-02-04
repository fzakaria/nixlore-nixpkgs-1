From: "l-raider" <l-raider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam`: Steam doesn't work with gamemode
Date: Wed, 04 Feb 2026 22:08:02 +0000
Message-ID: <389142.c3849991675@nixpkgs.nixlore.dev>
In-Reply-To: <389142@nixpkgs.nixlore.dev>
References: <389142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389142#issuecomment-3849991675
X-GitHub-Login: l-raider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we know the impact of the error message "gamemodeauto: dlopen failed - libgamemode.so: cannot open shared object file: No such file or directory"?

I can't really see that it affect anything since gamemode does what it is supposed to, changes cpu governor, renice the game process etc...

Might it be safe to ignore the error?
