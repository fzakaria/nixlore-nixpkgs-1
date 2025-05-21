From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Wed, 21 May 2025 06:05:28 +0000
Message-ID: <390150.c2896709552@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#issuecomment-2896709552
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make sure they are consistently in the pattern. The two first commits are correct, the last one is not.

Have a look at pretty much all the commits in nixpkgs to have an idea. 

It hasn't been reported by the ci because there's no automated checks for this, this is the reason why we do pull requests reviews manually.
