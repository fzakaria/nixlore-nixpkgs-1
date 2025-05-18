From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: use . instead of glob pattern for copying source
Date: Sun, 18 May 2025 00:53:31 +0000
Message-ID: <408195.c2888684073@nixpkgs.nixlore.dev>
In-Reply-To: <408195@nixpkgs.nixlore.dev>
References: <408195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408195#issuecomment-2888684073
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, I'm glad I stumbled onto this, didn't know this behavior of `cp` existed... I'll go and update one of my PRs :)

Edit: nvm, it doesn't work with `mv`... in any case, TIL
