From: "Sntx626" <Sntx626@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Mon, 05 Aug 2024 21:55:26 +0000
Message-ID: <264454.c2269987112@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#issuecomment-2269987112
X-GitHub-Login: Sntx626
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've opened up a [PR](https://github.com/nyabinary/nixpkgs/pull/7) to address your review.

Apart from the `runtimeDependencies` part, does that resolve your remarks?

And about your `runtimeDependencies` remark:

> Is that even used? We should probably just wrap the exectuable

Do I understand it correctly that you're saying that because `runtimeDependencies` is intended for libs?
As it stand now, Portmaster requires `iptables`: https://docs.safing.io/portmaster/architecture/os-integration#kernel-module

Would you mind on elaborating further (or referencing sources so that I know what you mean)?

Also how should the binary by wrapped?

-> We could also drop it alltogether, since the nixosModule does add it iptables to the env as well.
