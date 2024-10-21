From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus: Creating new containers/vms blocked by apparmor
Date: Mon, 21 Oct 2024 09:49:10 +0000
Message-ID: <350012.c2426177549@nixpkgs.nixlore.dev>
In-Reply-To: <350012@nixpkgs.nixlore.dev>
References: <350012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350012#issuecomment-2426177549
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintainer of Incus [Stéphane Graber](https://discuss.linuxcontainers.org/u/stgraber) wrote about the issue which I thought was worth attaching.

"So normally the AppArmor abstractions/base contains what’s needed for dynamic libraries to be loaded. All our profiles include that abstraction so we don’t need to specifically allow every single library.

There must be something odd going on with NixOS which causes that abstraction to not include a correct pattern for where Nix stores its libraries (/nix/storage/*/lib/so or something like that)."
