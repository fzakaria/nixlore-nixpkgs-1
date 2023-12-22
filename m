From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: woodpecker-*: 1.0.5 -> 2.0.0
Date: Fri, 22 Dec 2023 18:23:55 +0000
Message-ID: <267320.c1867961649@nixpkgs.nixlore.dev>
In-Reply-To: <267320@nixpkgs.nixlore.dev>
References: <267320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267320#issuecomment-1867961649
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked into this more and it seems like something goes wrong when converting from [woodpecker-ci/woodpecker@main/web/pnpm-lock.yaml](https://github.com/woodpecker-ci/woodpecker/blob/main/web/pnpm-lock.yaml?rgh-link-date=2023-12-20T19%3A01%3A01Z) to the vendored yarn lock. I tried building the frontend with pnpm but got stuck at somepoint.

I don't think that's it, given that the error is about `@rollup/rollup-linux-x64-gnu` which _is_ in the `yarn.lock`.
