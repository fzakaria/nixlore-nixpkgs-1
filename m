From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: only include used optional dependencies in check
Date: Wed, 01 Jan 2025 07:23:06 +0000
Message-ID: <369859.c2566886768@nixpkgs.nixlore.dev>
In-Reply-To: <369859@nixpkgs.nixlore.dev>
References: <369859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369859#issuecomment-2566886768
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the wrong approach.

AIUI this makes it so that everyone uses a customized package and therefore can't rely on the cached package.

What should be done instead is most likely to override pyopenssl to fix pysaml2 for synapse.
