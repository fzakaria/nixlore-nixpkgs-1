From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tools: Make the tools derivations overridable
Date: Fri, 08 Nov 2024 15:14:41 +0000
Message-ID: <353173.c2465008678@nixpkgs.nixlore.dev>
In-Reply-To: <353173@nixpkgs.nixlore.dev>
References: <353173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353173#issuecomment-2465008678
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just looked at this. However, `system.build` is a freeform submodule, so we can explicitly add these options and make them read only, but it feels a bit ad hoc.

Is there a downside to the current commit that simply makes sure that we use the same derivation everywhere? It seems like the simpler solution to me.

But if you feel strongly about this, I will add the explicit options and make them read only. The most important is to avoid silent inconsistencies.
