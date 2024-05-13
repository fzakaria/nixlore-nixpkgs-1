From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniscript: unstable-2022-07-19 -> unstable-2023-03-16
Date: Mon, 13 May 2024 12:02:59 +0000
Message-ID: <311338.c2107393050@nixpkgs.nixlore.dev>
In-Reply-To: <311338@nixpkgs.nixlore.dev>
References: <311338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311338#issuecomment-2107393050
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ./results/miniscript/bin/miniscript 
and(pk(A),or(pk(B),or(9@pk(C),older(1000))))
X    256.9000000000   114 and_v(or_c(pk(B),or_c(pk(C),v:older(1000))),pk(A)) and(pk(A),or(pk(B),or(9@pk(C),older(1000))))
```

Example from the [website](https://bitcoin.sipa.be/miniscript/) matches up on darwin (M2)
