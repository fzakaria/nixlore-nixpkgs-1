From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hledger-utils
Date: Fri, 17 Nov 2023 06:06:44 +0000
Message-ID: <267682.c1815796717@nixpkgs.nixlore.dev>
In-Reply-To: <267682@nixpkgs.nixlore.dev>
References: <267682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267682#issuecomment-1815796717
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, Just checked, between the 2 commits have different versions of ´hledger`.

So it might even be a change in that.

@simonmichael, did anything change between hledger 1.27.1 and 1.30.1 that would change how `hledger print -O json` would emit `~` entries in a forecast?
