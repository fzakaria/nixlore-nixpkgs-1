From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 18 Feb 2024 22:56:24 +0000
Message-ID: <287399.r1887344070@nixpkgs.nixlore.dev>
In-Reply-To: <287399@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#pullrequestreview-1887344070
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi,

I'm rather confused by why you branched off from [keyd](https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485121637) for this instead of continuing the previous PR? @h7x4 and I had a whole saga [implementing](https://github.com/NixOS/nixpkgs/pull/208747) the [libconfig serializer](https://github.com/NixOS/nixpkgs/pull/246115) which makes me feel a bit bad about this, as it seems [you didn't look](https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485113921) at the history of this much at all?

You're finishing it up which is great for others; but I wish you'd use some of the code I've been running for almost 3 years now (https://github.com/NixOS/nixpkgs/pull/167388). It's proven to be very stable. ([Last commit](https://github.com/ckiee/nixfiles/commit/364367f2))
