From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.textual: 0.72.0 -> 0.75.0
Date: Mon, 05 Aug 2024 03:33:21 +0000
Message-ID: <332289.c2268106092@nixpkgs.nixlore.dev>
In-Reply-To: <332289@nixpkgs.nixlore.dev>
References: <332289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332289#issuecomment-2268106092
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 332289` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 8 packages failed to build:
> 38 packages built:

Those 8 failures are not a result of this change, but rather of [this](https://github.com/NixOS/nixpkgs/pull/331173#issuecomment-2267365598) PR.

I have already created a separate PR to address [the graphrag failure](https://github.com/NixOS/nixpkgs/pull/332376) and another to address [the browsr](https://github.com/NixOS/nixpkgs/pull/332385) failure.

textual-paint uses an internally pinned version of textual as well, pinned to an antique version, in order to satisfy its upstream requirements.txt pins. Therefore, this change does not impact it, either.
