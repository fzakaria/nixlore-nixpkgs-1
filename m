From: "geekodour" <geekodour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Sun, 28 Jul 2024 16:44:04 +0000
Message-ID: <322400.c2254576903@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2254576903
X-GitHub-Login: geekodour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @ereslibre for the detailed explanation, super helpful!

I finally got this to work with nomad with a very hacky combination: https://github.com/hashicorp/nomad/issues/24990 (described here) but this combination uses `enableNvidia` so I think even if we show the deprecation warning, I think we should not remove `enableNvidia` totally in the next release etc until this gets fixed if that's being planned.

Let me know what do you think of this!
