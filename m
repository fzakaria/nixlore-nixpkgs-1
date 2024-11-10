From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-warp-time: init at 0.8.4
Date: Sun, 10 Nov 2024 08:49:30 +0000
Message-ID: <354046.c2466644641@nixpkgs.nixlore.dev>
In-Reply-To: <354046@nixpkgs.nixlore.dev>
References: <354046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354046#issuecomment-2466644641
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no CI error on any Linux platform. However there is a peculiar CI error for `sile.passthru.tests.test`, that I think we did encounter in the previous sile PR, but it has nothing to do with the zstd issue. I'm merging with the same confidence as before.
