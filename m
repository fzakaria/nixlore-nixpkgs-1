From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussing the legality/viability of using the Wayback Machine to freeze proprietary download links
Date: Tue, 17 Dec 2024 12:32:56 +0000
Message-ID: <359366.c2548339600@nixpkgs.nixlore.dev>
In-Reply-To: <359366@nixpkgs.nixlore.dev>
References: <359366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359366#issuecomment-2548339600
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Reject any package that does not have a stable download link

I find this extremely undesirable and it results in a extremely poor UX. You'd have to explain to users that their favourite package doesn't work because of some technical detail. That's not what they want to hear and will just drive people away from Nix.

> 2\. Host unmodified source files ourselves — this could open us up for litigation as well as consuming even more storage space than we already do now;

It also requires someone to maintain that infrastructure. NixOS infra maintenance is already thin spread enough as is.

The legal side of this is much more critical though and would require a decision of a board that is not currently functional. Even if a decision was made in favour at some point, that wouldn't eliminate the inherent risk.

I honestly do not see this happening at all.

> 3\. Maintain the status quo — aka do nothing.
> 
> 
> None of them sound ideal

While not ideal, I think this option is significantly better than the others.

***

I'd also still like to have a fourth option on this list: To host it ourselves but in an unofficial manner.

It doesn't have to be in the exact way I described but someone from the community taking it upon themselves is a valid option that we should consider.  
There's precedent for community member mirrors being used in Nixpkgs and IIRC it even was for the purpose of providing stable download links.

For unfreeRedistributable, there isn't even much risk involved for the person doing the mirroring.

Even non-redistributable things could be solved though by someone hosting it in a domicile where western copyright does not reach; the internet famously has barely any real borders.

Heck, someone could even just host it via TOR and nobody would be realistically be able to figure it out.

Point is: there are many ways to do this and they're not particularly unrealistic.
