From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Wed, 29 Jan 2025 18:56:26 +0000
Message-ID: <373107.c2622575793@nixpkgs.nixlore.dev>
In-Reply-To: <373107@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#issuecomment-2622575793
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There's no "abstracting" to be done here.
> 
> The abstraction was done in #339953.  That concept got approval and upvotes from a bunch of devs.  Nobody brought up any concerns.

I know, and I was one of the people that approved it. What I meant was that the ideal scenario would be for no abstraction to exist here.
I admit that I approved without properly understanding it nor nix as a whole as I was just a "noob" maintainer and doing one off updates without understanding nixpkgs philosophy and other things properly. I now know enough to realize it is not the ideal way of doing it, but I don't think it was a mistake as we didn't have the tools nor spare effort to properly implement it.

> I think this is getting off-topic for this PR, but it's an important discussion, so we should have it somewhere.

I agree, also I apologize if I'm getting too long-winded or ended up sounding rude, I ended up getting a bit heated but mostly because I was frustrated at my own incapability at getting my point across. I think I did a good job on the previous comment so I'll copy it to another issue so we can move this there.

I went ahead and removed the troubling commit, so everything should be fine to merge.
