From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Wed, 15 Nov 2023 21:06:47 +0000
Message-ID: <267084.c1813261953@nixpkgs.nixlore.dev>
In-Reply-To: <267084@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#issuecomment-1813261953
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like there's a good chance for this to become out of sync or slightly different from the RFC 39 implementation that does the initial invites.

A self-serve page does sound a lot easier though. If that exists we could have some very simple automation that posts a comment in PRs adding to the `maintainer-list.nix`, telling people to visit the page to get invited. This way we wouldn't need the continuously-running service anymore.

A small worry is that this wouldn't conform with RFC 39 anymore, which [specified how the automation should be done](https://github.com/NixOS/rfcs/blob/master/rfcs/0039-unprivileged-maintainer-teams.md#team-automation). So to do this right it should be another RFC to override the old one. Probably not a bad idea tbh, makes sure we don't miss anything. It would be entirely uncontroversial though, so I think this could be very quick.

If you're up for the task, I think this would be great to have, a PoC along with an RFC.
