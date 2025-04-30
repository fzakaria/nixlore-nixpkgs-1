From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: fix update script
Date: Wed, 30 Apr 2025 15:15:37 +0000
Message-ID: <403032.c2842339382@nixpkgs.nixlore.dev>
In-Reply-To: <403032@nixpkgs.nixlore.dev>
References: <403032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403032#issuecomment-2842339382
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so in theory `nurl` shouldn't be used for go packages to do this.

I don't agree with the interpretation of docs making `nix-prefetch` mandatory [forbidding other solutions].

Since `nurl` works. And `nix-prefetch` requires extra patching for it to work. And `nix-prefetch` is [badly maintained](https://github.com/msteen/nix-prefetch/issues/54) [[4 years](https://github.com/msteen/nix-prefetch/commit/a4773bfd1a799902990419bee5abd7f91b2f64cf) no update].
I'd rather stick to `nurl` here.

CC @figsoda @rorosen
