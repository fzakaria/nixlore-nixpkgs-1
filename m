From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.blis: 0.7.11 -> 1.0.0
Date: Wed, 28 Aug 2024 12:30:50 +0000
Message-ID: <333221.c2315193707@nixpkgs.nixlore.dev>
In-Reply-To: <333221@nixpkgs.nixlore.dev>
References: <333221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333221#issuecomment-2315193707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It breaks thinc 

Then we need an overlay there

> we can't depend on `numpy_2` inside python3Packages.

I think we can since we catch conflicts now. :) Please give it a shoot.
