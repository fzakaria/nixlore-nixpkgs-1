From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Sun, 20 Apr 2025 13:52:41 +0000
Message-ID: <397604.c2817179487@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2817179487
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think I've been pretty clear about what the binary wrapper is useful for in general on this PR as well.

I'm sure there are some edge cases of things that it is also good for, but its definitely for interpreters mainly.

If this version doesnt look good to anyone, despite being a completely functional tokenizer in bash in ~100 lines, I can maybe try my luck at an --add-flag some other day.

Also, are we not allowed to use -n but we can use xargs? Im kinda surprised by that. I wanted to pass out my array and it throws when you try to use `local -n out=$1` instead of `local outvarname=$1`
