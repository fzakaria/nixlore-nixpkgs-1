From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: use mold over ld.gold
Date: Sat, 12 Dec 2026 11:20:52 +0000
Message-ID: <600559.c7650645008@nixpkgs.nixlore.dev>
In-Reply-To: <600559@nixpkgs.nixlore.dev>
References: <600559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600559#issuecomment-7650645008
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my understanding is that `kodi` will fallback and no change is actually _required_ here

that being said... we could switch to `mold` - seems like a good idea, so thanks for the PR. how did you validate this? does cross compilation work? isn't there anything else required here... like a `stdenvAdapter` or something? 🤔

i think we should do a little bit of application and addon testing first... just in case  - are you able to test this?
