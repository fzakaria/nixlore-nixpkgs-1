From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] beets: 2.0.0 -> 2.2.0
Date: Sat, 23 Nov 2024 22:20:48 +0000
Message-ID: <358086.c2495671703@nixpkgs.nixlore.dev>
In-Reply-To: <358086@nixpkgs.nixlore.dev>
References: <358086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358086#issuecomment-2495671703
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using `beets-stable` from this PR in my configuration and it's working as expected:

https://github.com/montchr/dotfield/commit/f7391d42e89e11667afc0ffb9b095c7b052db556

Up until the release of 2.1.0, I had been applying a patch via `beets-unstable.override` to work around https://github.com/beetbox/beets/issues/5473, so I was happy to see the new release.
