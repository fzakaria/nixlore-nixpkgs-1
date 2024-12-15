From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rootfs-builder` omits `/usr/lib/gcc` directory from FHSEnv
Date: Sun, 15 Dec 2024 13:51:22 +0000
Message-ID: <365267.c2543882305@nixpkgs.nixlore.dev>
In-Reply-To: <365267@nixpkgs.nixlore.dev>
References: <365267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365267#issuecomment-2543882305
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably getting a bit off-topic, but is there a notable difference between `libgcc` and `libgcc.out` in this context? According to the [stdenv definition](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/check-meta.nix#L464-L482) and [the documentation](https://nixos.org/manual/nixpkgs/unstable/#chap-multiple-output) the installed outputs should default to `out` and `man`, given that `bin` is not available on `libgcc`.

As for this issue in particular, I suppose it has shifted from "broken behavior" to "undocumented behavior change"
