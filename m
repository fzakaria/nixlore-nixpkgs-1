From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ceph: NixOS manual service documentation
Date: Wed, 09 Oct 2024 16:09:57 +0000
Message-ID: <347524.c2402748426@nixpkgs.nixlore.dev>
In-Reply-To: <347524@nixpkgs.nixlore.dev>
References: <347524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347524#issuecomment-2402748426
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 if you feel like it you could give it a read.
If you see value in adding this or parts of it as-is I'll see if there's anything I can polish to get it out of WIP state.

A few parts felt very awkward (mentioning *cephadm*, or the *Upgrades* section entirely) and I'm open to removing or rewriting them.
Also not very confident in my writing, at least not on a level that is actually helpful to users looking at setting this up so.… eh *\*shrug\**

I'm primarily looking at [the NixOS Wiki on Ceph](https://wiki.nixos.org/wiki/Ceph) and feeling like it could actually use an in-tree explanation on this.
For all I care I can also move this entire thing to the Wiki instead too.
