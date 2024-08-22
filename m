From: "x3lfyn" <x3lfyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Thu, 22 Aug 2024 20:41:32 +0000
Message-ID: <313760.c2305595635@nixpkgs.nixlore.dev>
In-Reply-To: <313760@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#issuecomment-2305595635
X-GitHub-Login: x3lfyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi. regarding [this commit](https://github.com/NixOS/nixpkgs/commit/c5435f8253de8a1cc347b653500a0faecdfde76c) - what decision would be more reasonable?
1) use default version for `x86_64-darwin` system in `bun` package and baseline version in `bunBaseline` package (current state of this PR)
2) use baseline version in `bun` package and exclude `x86_64-darwin` system from `bunBaseline` package
