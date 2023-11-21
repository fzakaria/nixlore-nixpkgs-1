From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2311: Add release notes on lib
Date: Tue, 21 Nov 2023 16:39:39 +0000
Message-ID: <268871.c1821276756@nixpkgs.nixlore.dev>
In-Reply-To: <268871@nixpkgs.nixlore.dev>
References: <268871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268871#issuecomment-1821276756
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved it to the bottom for now, but these `lib` changes should _not_ go under "internal" changes. They are a stable and exposed API. I also think that generally curated release notes should go over non-curated ones.
