From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Wed, 02 Jul 2025 20:58:54 +0000
Message-ID: <419604.c3029308762@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3029308762
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure, but seeing as current solution is working, I wouldn't put much time into the yarn solution. Probably time is better spent into buildBunModule or the other bun hooks either way, as preference according to docs is to use the same runtime

I agree, `yarn.lock` and yarn hooks don't feel like a plug and play solution for this project.
