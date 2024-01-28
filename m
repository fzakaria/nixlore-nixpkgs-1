From: "slam-bert" <slam-bert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg: Fix licensing
Date: Sun, 28 Jan 2024 19:47:23 +0000
Message-ID: <282774.c1913702486@nixpkgs.nixlore.dev>
In-Reply-To: <282774@nixpkgs.nixlore.dev>
References: <282774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282774#issuecomment-1913702486
X-GitHub-Login: slam-bert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of the license problems, so thank you for making this fix!

I think this should be merged, as the [automatic pull request](https://github.com/NixOS/nixpkgs/pull/284124) that updates `rmg` to `0.5.6`, which includes the `cmake` option to enable or disable `angrylion-plus`, produces a broken binary. I agree that this works as an adequate solution for the time being.
