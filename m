From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd-fonts: Corrupted font files
Date: Mon, 09 Dec 2024 20:32:47 +0000
Message-ID: <363677.c2529386448@nixpkgs.nixlore.dev>
In-Reply-To: <363677@nixpkgs.nixlore.dev>
References: <363677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363677#issuecomment-2529386448
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried. It required running `fc-cache -rf`, restarting the system, and finally rerunning it. But now it is working.

Thank you @DerRockWolf!

I'll leave this open since I think it shouldn't require an extra command and it is happening when using home-manager, not `nixos-rebuild`, so it doesn't seem like solving the issue you linked would solve this. But if that is the intended way then this can be closed.
