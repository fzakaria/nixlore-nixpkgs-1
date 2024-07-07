From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: 9.1.21 -> 9.2.5
Date: Sun, 07 Jul 2024 19:03:17 +0000
Message-ID: <325280.c2212540179@nixpkgs.nixlore.dev>
In-Reply-To: <325280@nixpkgs.nixlore.dev>
References: <325280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325280#issuecomment-2212540179
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with both. But I feel strongly that the default should be stable.

Also, I don't think this PR has to be held up until that is implemented. Nobody really loses anything in this move to stable. People who might have relied on features under development in 9.1 will find these features stabilized in 9.2. Luckily 9.1.21 is pretty late in the dev cycle so it should be pretty close already.
