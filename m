From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: 0.9.0 -> 0.9.1
Date: Fri, 16 Aug 2024 21:20:08 +0000
Message-ID: <333507.c2294329248@nixpkgs.nixlore.dev>
In-Reply-To: <333507@nixpkgs.nixlore.dev>
References: <333507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333507#issuecomment-2294329248
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stalwart is, unfortunately, still failing a number of tests on hydra, even with the new changes: https://hydra.nixos.org/build/269871892/nixlog/1

re build times: They seem very long to me as well, on my servers it takes ~2h to build (and at least 14 GiB of RAM) to build stalwart-mail.

As mentioned before, the problem is especially apparent, since stallwart-(cli|main) seems to be built twice (once for testing), even though I fail to see why.
