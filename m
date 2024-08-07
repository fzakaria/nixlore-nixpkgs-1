From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.mapDataRecursiveCond: init
Date: Wed, 07 Aug 2024 12:56:19 +0000
Message-ID: <331384.c2273409569@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384#issuecomment-2273409569
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres Nixpkgs `lib` is like the libc of the Nix ecosystem. We should be conservative about changes, particularly in the `attrsets` and `lists` sub-libraries, which have well defined, bounded behavior that everyone should be able to rely on.

Understood.

> 
> > It makes few to no sense.
> 
> This could be considered disrespectful.

I was not meant to be disrespectful. 
I was pointing out that the redundancy implied by this implementation was confusing.

Regardless, apologies for my bad take.
