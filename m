From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: fix build
Date: Wed, 10 Jul 2024 12:12:42 +0000
Message-ID: <326091.c2220352367@nixpkgs.nixlore.dev>
In-Reply-To: <326091@nixpkgs.nixlore.dev>
References: <326091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326091#issuecomment-2220352367
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 326091` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- phpactor
- vimPlugins.phpactor

Additionally I tested autocompletion:
```
~/.cache/nixpkgs-review/pr-326091/results/phpactor/bin$ ./phpactor index:
build   clean   query   search  
```
Looks good. Thank you.
