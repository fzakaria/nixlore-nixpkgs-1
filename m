From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Fri, 30 May 2025 18:27:01 +0000
Message-ID: <411870.c2923110642@nixpkgs.nixlore.dev>
In-Reply-To: <411870@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#issuecomment-2923110642
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is blocking python 3.13 support for chromadb which underlies a good bit of the Ai ecosystem.
> 
> Is that the reason you want this backported to 25.05? Python 3.12 will remain the default there. I don't think the removal of `python3Packages.pulsar` should be backported.

Yes. I can remove the backport.

Update: Done.
