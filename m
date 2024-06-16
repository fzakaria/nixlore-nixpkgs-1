From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Sun, 16 Jun 2024 06:39:56 +0000
Message-ID: <310617.c2171091047@nixpkgs.nixlore.dev>
In-Reply-To: <310617@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#issuecomment-2171091047
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 310617` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> > 16 packages marked as broken and skipped:
> > 13 packages failed to build:
> 
> Probably unrelated. Now I see the same, yesterday it was OK.

Yes it could be failures related to the processing power of the machine you used. @siraben try to use `nix build --max-jobs 1 --cores 2` on those failing attributes.
