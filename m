From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunwind: 1.8.0 -> 1.8.1
Date: Tue, 27 Feb 2024 01:24:54 +0000
Message-ID: <291682.r1902290469@nixpkgs.nixlore.dev>
In-Reply-To: <291682@nixpkgs.nixlore.dev>
References: <291682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291682#pullrequestreview-1902290469
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As a random sampling of things that depend on libunwind, I built:

1. opentracker
2. watchman
3. freetalk

... on `86_64-linux`. Everything came up roses. Ended up being ~170 packages, including LLVM, Rust, and other big boys.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
