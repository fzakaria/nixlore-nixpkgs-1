From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 27 Aug 2024 16:18:24 +0000
Message-ID: <324911.c2313001199@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2313001199
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I think this is as ready as it can be, BUT there is one [related comment in an unrelated issue](https://github.com/NixOS/nixpkgs/issues/20886#issuecomment-265952327) that stated that `xen-watchdog` would sometimes crash dom0 if you updated Xen with a `nixos-rebuild switch` instead of rebooting. I tried reproducing this by setting my Xen from `xenPackages.xen_4_16` to `xenPackages.xen_4_19`, but `xen-watchdog` was fine with it. I think it might have been an upstream issue that Xen already fixed, but some testing would be helpful.
