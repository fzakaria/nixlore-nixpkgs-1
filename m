From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hare: unstable-2024-02-08 -> 0.24.0
Date: Wed, 21 Feb 2024 16:59:37 +0000
Message-ID: <289620.c1957307558@nixpkgs.nixlore.dev>
In-Reply-To: <289620@nixpkgs.nixlore.dev>
References: <289620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289620#issuecomment-1957307558
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we set proper version?
```sh
$ results/harec/bin/harec -v
harec dev
$ results/hare/bin/hare version
hare dev-nixpkgs
```

https://git.sr.ht/~sircmpwn/hare/tree/master/item/Makefile#L13
https://git.sr.ht/~sircmpwn/harec/tree/master/item/Makefile#L12
