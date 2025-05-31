From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 24.11 -> 25.02.5
Date: Sat, 31 May 2025 15:26:52 +0000
Message-ID: <392737.c2925329355@nixpkgs.nixlore.dev>
In-Reply-To: <392737@nixpkgs.nixlore.dev>
References: <392737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392737#issuecomment-2925329355
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst the missing-hashes file is generated as documented [here](https://nixos.org/manual/nixpkgs/unstable/#javascript-yarnBerry-missing-hashes), with `yarn-berry-fetcher missing-hashes`.

I think it's okay to leave that to the general nixpkgs documentation, just like the other common functions (`fetchGitHub` etc) are documented elsewhere
