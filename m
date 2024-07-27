From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Sat, 27 Jul 2024 20:50:51 +0000
Message-ID: <330477.c2254251382@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#issuecomment-2254251382
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW I built `default.nix` on `aarch64-darwin` successfully earlier, and other than some cosmetics this PR seems fine.

That's not the same thing - now the expression is very different - it is not even located in the same place and it, and it doesn't build the same sources.

> `nixpkgs-review` is taking a long while...

Yea I should have recommended to you to wait a bit for ofborg to finish evaluation here so that you won't run it locally. See the ofborg (first) feature explained [here](https://github.com/Mic92/nixpkgs-review?tab=readme-ov-file#features). ofborg just finished evaluating attributes here, so respawning `nixpkgs-review` should at least start building things a bit faster. If it already builds attributes for you, there is no way to speed it up.
