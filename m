From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Streamlined Derivation
Date: Wed, 26 Jun 2024 03:43:46 +0000
Message-ID: <322199.c2190496707@nixpkgs.nixlore.dev>
In-Reply-To: <322199@nixpkgs.nixlore.dev>
References: <322199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322199#issuecomment-2190496707
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no way that I'm aware of of getting the Crowdin translations. Upstream uses a script for it which we can also use, but we'd need to be code owners for that. I tried looking at multiple ways of doing it and concluded the only way of getting the translations is to download the built package, remove the built stuff and then rebuild, which is excessive, imo.
