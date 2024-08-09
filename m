From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Fri, 09 Aug 2024 23:54:52 +0000
Message-ID: <313497.c2278890324@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2278890324
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think we should just drop flake support. It wasn't in the original script anyway and it needs a full design in a separate PR.
> 
> I mean, flakes are very widely used, so I don't know if that would be the wisest decision? Idk.

The reason we should do this is that it has taken three months to merge this, which is very silly given that it was in a state to be an incremental improvement (minus new flake functionality) a month or two ago. Thus the flake functionality should be split out and worked on separately.
