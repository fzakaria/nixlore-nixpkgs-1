From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Wed, 29 Jan 2025 08:09:05 +0000
Message-ID: <287923.c2620945290@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2620945290
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enjoyed helping out a lot, learned a lot about Nix along the way. 

Sound plan to make the advanced config handling into a separate PR. With my poc, posted before, I think it's possible to read the qbittorent ini format and merge it with the declarative config, but it will take some more thought to refine it and make it ready to merge.

I can take a look at the queued and skipped tests. In my PR I always ran the tests manually so I didn't investigate the CI way to run tests. Seems like there needs to be a `passthru` specified someplace.

For the fitting types. You don't mean fitting types to the `serverConfig` option right? Do you have any pointers on fitting types to a function? Like I said, I'm pretty new to Nix, so I'm not so sure what it entails to fit types to a function.
