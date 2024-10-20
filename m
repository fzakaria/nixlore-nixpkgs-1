From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uhd: 4.6.0.0 -> 4.7.0.0
Date: Sun, 20 Oct 2024 00:18:49 +0000
Message-ID: <349079.r2379825069@nixpkgs.nixlore.dev>
In-Reply-To: <349079@nixpkgs.nixlore.dev>
References: <349079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349079#pullrequestreview-2379825069
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK CI is green for `gnuradio` except for `x86_64-darwin` in which it times out; I'm optimistic it won't be an issue on Hydra. For `gnuradio3_8` it is fully green, and I also checked locally `gnuradio3_8Packages.{osmo,lime}sdr` and they are OK.

Diff LGTM.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
