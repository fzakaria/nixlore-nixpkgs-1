From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.plotly: 5.24.1 -> 6.0.1
Date: Thu, 10 Apr 2025 22:17:39 +0000
Message-ID: <397787.c2795286598@nixpkgs.nixlore.dev>
In-Reply-To: <397787@nixpkgs.nixlore.dev>
References: <397787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397787#issuecomment-2795286598
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should probably target staging given the number of dependents?

I'm rebasing onto it, yeah

-----

> Numpy is seemingly not a propagated input

As it should be, see `optional-dependencies`
