From: "bptato" <bptato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chawan: `mancha -k` doesn't find results
Date: Sat, 05 Oct 2024 20:36:22 +0000
Message-ID: <346082.c2395191125@nixpkgs.nixlore.dev>
In-Reply-To: <346082@nixpkgs.nixlore.dev>
References: <346082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346082#issuecomment-2395191125
X-GitHub-Login: bptato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this thing reusing the man-db caches to search for man pages? If so, it probably can't find NixOS caches, man-db as well had to be patched to work correctly.

No, it's nowhere that sophisticated. mancha just shells out to man, so if man works, then so should mancha.

> If I recall correctly it's patched to use mandoc because of a particular flag mancha requires.

It works with man-db on Debian, so I don't understand why this is needed.
