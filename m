From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.11.18.00 -> 2024.12.09.00
Date: Fri, 20 Dec 2024 15:21:26 +0000
Message-ID: <362234.c2557210212@nixpkgs.nixlore.dev>
In-Reply-To: <362234@nixpkgs.nixlore.dev>
References: <362234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362234#issuecomment-2557210212
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`folly` [fails on `*-darwin`](https://hydra.nixos.org/eval/1810588?filter=folly&compare=1810543&full=#tabs-now-fail), apparently as a regression of `master..staging-next`, so that might be a concern.  (but your derivations above are x86_64-linux)  This PR does fix that, but I'm not sure how important these libs are on darwin.
