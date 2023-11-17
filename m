From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: allow for bootspec-less generations
Date: Fri, 17 Nov 2023 00:56:01 +0000
Message-ID: <267985.c1815566371@nixpkgs.nixlore.dev>
In-Reply-To: <267985@nixpkgs.nixlore.dev>
References: <267985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267985#issuecomment-1815566371
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the ofborg run made me realize the `synthesize` tool is not working for `aarch64-linux`, I've opened a PR upstream and added a patch for now.
