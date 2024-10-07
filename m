From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: 0-unstable-2024-10-04 -> 0-unstable-2024-10-06
Date: Mon, 07 Oct 2024 14:57:53 +0000
Message-ID: <346759.c2397170446@nixpkgs.nixlore.dev>
In-Reply-To: <346759@nixpkgs.nixlore.dev>
References: <346759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346759#issuecomment-2397170446
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened #347103 to supersede this.

> It would be great if recent changes cloud be picked up, since the recent version broke my system config (using 24.05). See also [zhaofengli/attic#181](https://github.com/zhaofengli/attic/pull/181).
> 
> With the current version breaking actual setups it would be great if it could then be backported rather quickly...

The version currently in nixpkgs doesn't have https://github.com/zhaofengli/attic/pull/177 so I think it's unrelated. This PR will bring it in, and we don't want to bump to a version with known regressions.
