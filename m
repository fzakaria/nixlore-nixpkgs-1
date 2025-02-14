From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fail GHA eval on non-empty stderr
Date: Fri, 14 Feb 2025 17:03:09 +0000
Message-ID: <381266.c2659842745@nixpkgs.nixlore.dev>
In-Reply-To: <381266@nixpkgs.nixlore.dev>
References: <381266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381266#issuecomment-2659842745
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran this 3 times:
- once on master, it doesn't fail
- once on haskell-updates, to my surprise it didn't fail either... 
- because the eval warnings I saw there yesterday got fixed in bb9e2af866102976797da9cda264a7e97959c40d - so I ran it a 3rd time before that commit

As expected when those warnings show up, it errors out. The warnings are visible in the log output, too.

It does what it says!
