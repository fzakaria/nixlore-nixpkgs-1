From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Wed, 30 Apr 2025 05:45:18 +0000
Message-ID: <402079.c2840869948@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2840869948
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xavicampa I would like to offer the perspective, that it is very much worth it to review packages that you care about and help catch errors like this early.

Of course, if you can contribute build resources (I guess that means money) to the project, that would have the potential to solve the problem for real.

Then again, having more of nix move to content addressed storage, might also help kill mass rebuilds in the long term, but that's something that is probably much more work.
