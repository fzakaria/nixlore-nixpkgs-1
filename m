From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: woodpecker-*: 1.0.5 -> 2.0.0
Date: Wed, 20 Dec 2023 19:01:01 +0000
Message-ID: <267320.c1864989161@nixpkgs.nixlore.dev>
In-Reply-To: <267320@nixpkgs.nixlore.dev>
References: <267320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267320#issuecomment-1864989161
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this more and it seems like something goes wrong when converting from https://github.com/woodpecker-ci/woodpecker/blob/main/web/pnpm-lock.yaml to the vendored yarn lock. I tried building the frontend with pnpm but got stuck at somepoint.
