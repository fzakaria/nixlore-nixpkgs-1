From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtypec: init at 0.6.1
Date: Thu, 30 Nov 2023 01:27:41 +0000
Message-ID: <270763.c1832959358@nixpkgs.nixlore.dev>
In-Reply-To: <270763@nixpkgs.nixlore.dev>
References: <270763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270763#issuecomment-1832959358
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a naive stab at it, but it complains about references in a new commit. I'm also not sure if it should be `out/lib`, `lib/bin`, or `out/bin`.

`error: cycle detected in build of '/nix/store/12val53iwgjwbq0gmdd5xn1m75gm4cb2-libtypec-0.4.0.drv' in the references of output 'bin' from output 'out'`
