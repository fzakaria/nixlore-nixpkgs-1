From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Sat, 23 Nov 2024 07:21:16 +0000
Message-ID: <327052.c2495380027@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#issuecomment-2495380027
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly enough, nixpkgs-review didn't figure out the two Haskell packages that were affected on my runs but this should fix them. The other ones that could be affected were marked as broken.

And acl2 did eventually compile on my box. The degree of parallelism directly affects how much memory it eats up.
