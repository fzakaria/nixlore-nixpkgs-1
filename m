From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uhd: 4.6.0.0 -> 4.7.0.0
Date: Mon, 18 Nov 2024 10:06:28 +0000
Message-ID: <349079.c2482509953@nixpkgs.nixlore.dev>
In-Reply-To: <349079@nixpkgs.nixlore.dev>
References: <349079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349079#issuecomment-2482509953
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am the one who reintroduced the old swig 3 derivation. The diff between GR 3.10 and 3.8 is so big that I doubt it would be easy enough even for someone with swig experience to perform such a backport. However, I'd be happy to review such a PR removing swig3.
