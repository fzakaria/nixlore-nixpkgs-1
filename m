From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 25 Aug 2024 14:57:41 +0000
Message-ID: <324911.c2308884992@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2308884992
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One minor thing that I've noticed: Plymouth is broken when booting in Xen. I doubt it's worth the trouble to investigate, as Xen is mostly used on servers and I don't think desktop users of Xen will care too much about Plymouth.

Still, if anyone has any idea why Plymouth doesn't show up, let me know!
