From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: change `pathInStore` to allow leading period
Date: Mon, 13 Jan 2025 18:28:02 +0000
Message-ID: <373285.c2587896484@nixpkgs.nixlore.dev>
In-Reply-To: <373285@nixpkgs.nixlore.dev>
References: <373285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373285#issuecomment-2587896484
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume what the changelog means is that paths like `/nix/store/<hash>-.foo` are now allowed. This obviously doesn't make a difference here.
