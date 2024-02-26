From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Mon, 26 Feb 2024 09:55:09 +0000
Message-ID: <289865.c1963722127@nixpkgs.nixlore.dev>
In-Reply-To: <289865@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#issuecomment-1963722127
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #288357 is available on `master` and `nixos-unstable`, I've tried building this again but now I always get hangs when testing `debugpy` (and this looks like #262000). I've let the tests run multiple times for multiple hours now and always had hangs at 23%. Maybe we could just override it in `pynitrokey` and `nitrokeyapp2` to disable the tests?
