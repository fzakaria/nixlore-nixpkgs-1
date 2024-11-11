From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Mon, 11 Nov 2024 23:58:14 +0000
Message-ID: <350097.c2469310645@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2469310645
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a huge gotcha that I don't feel comfortable sneaking in right before release for `stateVersion=="24.11"`. I was honestly shocked to see the previous attempt be self-merged. You risk locking people out of their fleet.

I'm not convinced this has received enough visibility/consensus, as such I'd prefer for the people running bleeding unstable to first have a chance to get a feel for it. What are your opinions @NixOS/nixos-release-managers ?
