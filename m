From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 11:21:50 +0000
Message-ID: <415695.c2962300511@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962300511
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think we can rely on @r-ryantm for time‐sensitive security updates. It’s not architected for that and it can fail or be too slow for all kinds of reasons, and any failures are basically silent modulo best‐effort pings from a third‐party Matrix bot. It’d be nice to have automatic updates reliable enough and with loud enough failures to work for even security‐sensitive packages, but just making a timer a bit faster isn’t going to achieve that. Relying on the merge bot also won’t work when a package needs adapting to work for a security update.

> Maybe some people will want to be in this team, but I find it weird to promise to maintain arbitrary browsers that _someone else_ decides to add in.

👍

Maintaining browser packages effectively is already sufficient work that I can’t imagine this team providing adequate coverage to a dozen Firefox and Chromium forks in varying states of upstream and downstream maintenance, let alone more obscure engines. If a browser has to rely on a fallback team to have sufficient people even nominally involved that seems like a problem in itself. I think part of the idea with requiring committers is to have trusted oversight that updates are reliably happening at all, and even if this team can merge PRs quickly I doubt it will be able to keep track of how many updates of those browsers are being missed entirely.
