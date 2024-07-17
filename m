From: "mcmah309" <mcmah309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage Cannot Append to Environment Variables
Date: Wed, 17 Jul 2024 18:10:31 +0000
Message-ID: <277750.c2233937863@nixpkgs.nixlore.dev>
In-Reply-To: <277750@nixpkgs.nixlore.dev>
References: <277750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277750#issuecomment-2233937863
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work around!

Augmenting environment variables is a pretty common operation when using Containerfiles. So much so that when we ran into this issue, we abandoned our effort to move our Containerfiles to nix. As a user, I'd prefer an escaping syntax, but if not, at least having something equivalent built in would be very helpful.
