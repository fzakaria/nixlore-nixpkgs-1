From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: fix update script; use finalAttrs
Date: Thu, 27 Feb 2025 22:41:29 +0000
Message-ID: <385409.c2689271579@nixpkgs.nixlore.dev>
In-Reply-To: <385409@nixpkgs.nixlore.dev>
References: <385409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385409#issuecomment-2689271579
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since this is now much larger than an update script fix can we update the commit message and pull request title?
> 
> I agree on the PR title, but the commits already describe what they do, so I don't think there is much to change there.

Oops right I didn't notice you split the commits up already. My bad.

---

Can again confirm that the update script correctly updates the package in all the right places and the updated package then builds as expected with that latest changes.
