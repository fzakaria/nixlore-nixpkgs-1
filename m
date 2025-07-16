From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `srcOnly` does not work with `stdenvAdapters` which set `env.NIX_CFLAGS_COMPILE`
Date: Wed, 16 Jul 2025 22:10:32 +0000
Message-ID: <269539.c3081352355@nixpkgs.nixlore.dev>
In-Reply-To: <269539@nixpkgs.nixlore.dev>
References: <269539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269539#issuecomment-3081352355
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implemented a solution to this at #425937, especially b72cffb8766953ccd48d34ee322d53e09232d5c5. Still needs some polishing and testing which I'll get to in the next days.
