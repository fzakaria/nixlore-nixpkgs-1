From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 28 Jul 2024 10:53:27 +0000
Message-ID: <324693.c2254472710@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2254472710
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @alyssais, as your insight is valuable here as a kernel maintainer and someone familiar with Xen through Qubes.
> 
> I'm afraid this vastly overestimates my familiarity with Xen. I think the only thing I can really say is, do we really need all these different versions?

Well, there's no real difference between having them all or just the latest. They're useful for future work regarding downstreams, such as building Qubes' patched Xen, which is pinned to 4.17.4 instead of >4.18. Additionally, [some people](https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2241777183) prefer to use an earlier version of the package for stability reasons. I can maintain them all with no issues, thanks to the `generic.nix` builder and a surplus of machines.
