From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccextractor: Fails to build
Date: Fri, 06 Jun 2025 03:15:43 +0000
Message-ID: <414092.c2947954441@nixpkgs.nixlore.dev>
In-Reply-To: <414092@nixpkgs.nixlore.dev>
References: <414092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414092#issuecomment-2947954441
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The overlay I'm using as a workaround](https://gist.github.com/jasom/18696f007731e0601f07ef119008fd79)

Note that I couldn't figure out how the `fetchCargoVender` code in the existing .nix works, so I switched to using `importCargoLock` with a slightly tweaked lock-file.

I can make a PR  based off of these changes if @emilazy is okay with this approach, otherwise someone else will have to do this.
