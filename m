From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno: 1.5.0 -> 1.5.1
Date: Fri, 29 Dec 2023 14:53:59 +0000
Message-ID: <277522.c1872147119@nixpkgs.nixlore.dev>
In-Reply-To: <277522@nixpkgs.nixlore.dev>
References: <277522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277522#issuecomment-1872147119
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lucasew
> 
> 1. Set meta.sourceProvenance
> 2. remove period at the end of meta.description

When we introduced this at [1] our intention was to at first package it from binary until we found out how to package from source. Our try to package from source is [2] and it's stuck into the limbo. That's the canonical package, so I would rather close this PR if it's not accepted as is. That PR packaging it from source is the future of this package.

[1] https://github.com/NixOS/nixpkgs/pull/258341
[2] https://github.com/NixOS/nixpkgs/pull/261139
