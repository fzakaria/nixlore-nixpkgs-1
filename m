From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos-rebuild-ng: implement the remaining missing features
Date: Sat, 30 Nov 2024 18:31:22 +0000
Message-ID: <360215.c2509135112@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215#issuecomment-2509135112
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @r-vdp can you test this PR and see if `--target-host` works with `test`?
> 
> Do not forget to pass `--fast` while testing otherwise it will try to do the re-exec and load the older `nixos-rebuild-ng`.

Cool, I'll try this out tomorrow!

I usually fetch-patch PR diffs and apply them to my nixpkgs instance, so with that setup I think that even without `--fast` I'd get the correct nixos-rebuild implementation.
