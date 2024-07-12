From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nicstat: init at 0-unstable-2018-05-09
Date: Fri, 12 Jul 2024 22:50:59 +0000
Message-ID: <324417.c2226470390@nixpkgs.nixlore.dev>
In-Reply-To: <324417@nixpkgs.nixlore.dev>
References: <324417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324417#issuecomment-2226470390
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this really needed? The repository seems to be archived and the last commit is from 6 years ago. No offense but it sounds like a maintenance burden and a magnet for attracting CVEs.

Attracting CVEs where? Affecting Nix's build infrastructure?

If you could point me to alternatives that provide similar functionality, I'd be very grateful. :)
To me, the software is just "done". (And it's not hugely complex.) Therefore, it doesn't need to be updated regularly.

> EDIT: and this does not compile on `aarch64-darwin` so I don't know the point for setting `unix` in `meta.platforms`.

@AndersonTorres, could you please clarify this? :)
