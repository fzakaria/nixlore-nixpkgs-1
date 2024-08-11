From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanata: fix enabling kanata using `nixos-rebuild switch`
Date: Sun, 11 Aug 2024 12:05:51 +0000
Message-ID: <331534.c2282736960@nixpkgs.nixlore.dev>
In-Reply-To: <331534@nixpkgs.nixlore.dev>
References: <331534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331534#issuecomment-2282736960
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer this to be fixed in a more general case. It'll be very hard to find out where fixes like these are made all across nixpkgs, and it is arguably something that should work out of the box. 

However, if it can't be fixed in a reasonable time, specific workarounds are fine IMHO, as long as they're clearly marked as such - which currently is not the case. 

Can you start by opening an issue in nixpkgs, describing the general issue, linking to here (and maybe other places) as examples, and make sure we link to this issue in a comment close to where the workaround is added?
