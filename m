From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussing the legality/viability of using the Wayback Machine to freeze proprietary download links
Date: Tue, 17 Dec 2024 10:41:18 +0000
Message-ID: <359366.c2548111009@nixpkgs.nixlore.dev>
In-Reply-To: <359366@nixpkgs.nixlore.dev>
References: <359366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359366#issuecomment-2548111009
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think from a very distinctly non-lawyerish perspective the use of IA as a CDN is the thing that worries me the most (thanks for pointing out the derivative/original distinction, though!) — while the idea of using IPFS sounds enticing, IMO it's more of a long-term, far-in-the-future solution to something we need to address now.

Assuming your interpretation of copyright law is correct (and TBH, none of us are qualified to speak in favor or against it), then we have some interim solutions that might work for now (if upstream cannot be contacted, or is unwilling to provide stable download links):

1. Reject any package that does not have a stable download link — this, however, can be very problematic for certain libraries such as [libbass](https://www.un4seen.com/) that many packages depend on (alternatively, we can only reject either *new* packages or *leaf* packages, up to debate);

2. Host unmodified source files ourselves — this could open us up for litigation as well as consuming even more storage space than we already do now;

3. Maintain the status quo — aka do nothing.

None of them sound ideal, but they are what we can feasibly do as of now.
