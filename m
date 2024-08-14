From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 14 Aug 2024 13:28:23 +0000
Message-ID: <324911.c2288746995@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2288746995
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes...? (I thought about it for a few seconds, wait, `hvmloader` will be invoked automatically if I try to boot a DomU with `type = "hvm"`, right?)

Yes, then you haven't changed the hvmloader, which means it worked successfully! I was a bit concerned considering the number of warnings during HVM compilation, and I thought that my testing might have been a fluke. It's very good to know that it wasn't!
