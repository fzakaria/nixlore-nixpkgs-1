From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox browserpass broken in unstable
Date: Sat, 21 Oct 2023 19:29:33 +0000
Message-ID: <262600.c1773902116@nixpkgs.nixlore.dev>
In-Reply-To: <262600@nixpkgs.nixlore.dev>
References: <262600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262600#issuecomment-1773902116
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new option is passed in as an override to the Firefox package: https://github.com/NixOS/nixpkgs/commit/d3c27efa36abeb7f65cc8764d73d7805128c5386#diff-2517ccea239f5cb479204bf923c5a91e8fb914de25c4493f16ed21ad4a346b97R223

You want to be using `programs.firefox.enable` so the override is actually applied.
