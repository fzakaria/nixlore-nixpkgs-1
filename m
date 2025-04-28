From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 10.9.0 -> 10.10.0
Date: Mon, 28 Apr 2025 08:37:18 +0000
Message-ID: <402430.r2798500638@nixpkgs.nixlore.dev>
In-Reply-To: <402430@nixpkgs.nixlore.dev>
References: <402430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402430#pullrequestreview-2798500638
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the binaries, changes LGTM!

Teleport aarch64-darwin is green on hydra, but I see from the logs the builder just run out of space, should be good to go.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
