From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: fix `--version` showing date in the 80s
Date: Sat, 26 Apr 2025 09:21:42 +0000
Message-ID: <401974.c2831987155@nixpkgs.nixlore.dev>
In-Reply-To: <401974@nixpkgs.nixlore.dev>
References: <401974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401974#issuecomment-2831987155
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I misunderstood, the version is correct, all this does is fix the date. Frankly that doesn't need to be fixed at all.

If you'd like to make the date configurable please open a PR upstream so it can be set the same way as GH_VERSION and we can continue using the makefile.
