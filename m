From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] testers: add more parameters, add testVersion to my maintained packages
Date: Sun, 26 May 2024 17:24:02 +0000
Message-ID: <306307.c2132292402@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307#issuecomment-2132292402
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build issue on `x86_64-darwin` seems unrelated:
> error: a 'x86_64-linux' with features {} is required to build '/nix/store/0w4d3xh6ykidx2k473djpxplnhyp8ph9-Xresources-Xft.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}
