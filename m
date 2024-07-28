From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Sun, 28 Jul 2024 17:00:14 +0000
Message-ID: <330477.c2254580839@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#issuecomment-2254580839
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for the report @tko. Maybe an update to `suscan` will fix the issue. I checked that `sigdigger` compiles on `x86_64-linux` with the `suscan` update I just pushed, and I checked basic functionality of both packages' commands.

I will give a few days for the maintainers of both packages (@polygon and @oxapentane) to respond to this `suscan` update, and I will also let a few more days for ofborg to build this on `aarch64-darwin`. If you really want to speed things up, you can run a `nixpkgs-review` once more, but that's up to you :). Thanks again for contributing your local hardware's time :).
