From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchrl: disable flaky tests
Date: Fri, 07 Jun 2024 08:18:07 +0000
Message-ID: <317953.r2103931378@nixpkgs.nixlore.dev>
In-Reply-To: <317953@nixpkgs.nixlore.dev>
References: <317953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317953#pullrequestreview-2103931378
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes, torchrl tests are quite annoying.
Also, I tried enabling xdist, but it was causing even more unstabilities.

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
