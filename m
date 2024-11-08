From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minver: bump to 2.3.17
Date: Fri, 08 Nov 2024 21:49:07 +0000
Message-ID: <354586.c2465803350@nixpkgs.nixlore.dev>
In-Reply-To: <354586@nixpkgs.nixlore.dev>
References: <354586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354586#issuecomment-2465803350
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this is not really what minver is supposed to be used for, it's documented as the "minimum required version for evaluating Nixpkgs". It's arguably even possible to evaluate with Nix 2.3 but substitute with 2.3.17 to use zstd. So is this really the right place to make this change? What happens if we just don't do this? Is there another mechanism that fits better?

Nothing obvious comes to mind, so this might really be the best way of doing it, but I'd like to see a bit more background on why this is needed.
