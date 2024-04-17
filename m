From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make `npm`/`yarn` hooks not depend on `nix`
Date: Wed, 17 Apr 2024 14:15:57 +0000
Message-ID: <304779.c2061369721@nixpkgs.nixlore.dev>
In-Reply-To: <304779@nixpkgs.nixlore.dev>
References: <304779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304779#issuecomment-2061369721
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's true, I missed that. For prefetch-npm-deps, we should make an unwrapped derivation and just split executables and do different wrapping for fixup and such I guess? But ugh...

I'll try to work on this over the next few days if I have time, but I'm very time-limited
