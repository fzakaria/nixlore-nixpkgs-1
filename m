From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bite: migrate to new apple-sdk pattern
Date: Thu, 14 Nov 2024 03:24:29 +0000
Message-ID: <355556.r2434968318@nixpkgs.nixlore.dev>
In-Reply-To: <355556@nixpkgs.nixlore.dev>
References: <355556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355556#pullrequestreview-2434968318
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

testing to make sure this pr worked i realized bite is marked broken  on x86_64 darwin (must have missed that) but also that it wasn't working on aarch64-darwin (unrelated to this pr)

have a draft (https://github.com/NixOS/nixpkgs/pull/355807) that updates to the latest version, which seems to fix the issues on (aarch64) darwin, as well as incorporates these darwin changes

don't care either way if we want to update the darwin stuff and update separately or just use mine

Reviewed-by: vinnymeller <vinnymeller@users.noreply.github.com>
