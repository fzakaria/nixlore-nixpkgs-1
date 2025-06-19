From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil-unstable: unstable-2023-12-06 -> unstable-2025-05-13
Date: Thu, 19 Jun 2025 19:58:44 +0000
Message-ID: <414581.r2943922272@nixpkgs.nixlore.dev>
In-Reply-To: <414581@nixpkgs.nixlore.dev>
References: <414581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414581#pullrequestreview-2943922272
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
--------- Report for 'x86_64-linux' ---------
1 package marked as broken and skipped:
glow-lang

1 package failed to build:
gerbil

1 package built:
gerbil-unstable
```

[`gerbil` build log](https://pastebin.com/HfhjsZYt)

While `gerbil-unstable` does build, attempting to run (even with `--help`) gives the following error:
```
gerbil: error while loading shared libraries: libgambit.so: cannot open shared object file: No such file or directory
```
