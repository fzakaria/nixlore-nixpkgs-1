From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Veloren on Darwin
Date: Mon, 13 Jan 2025 22:55:57 +0000
Message-ID: <372702.c2588400049@nixpkgs.nixlore.dev>
In-Reply-To: <372702@nixpkgs.nixlore.dev>
References: <372702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372702#issuecomment-2588400049
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Veloren doesn't support building on the latest rust nightly (and likely wont for a while, because of how often things break there), instead we use a pinned nightly toolchain which is currently `2024-07-07` (also found in the `rust-toolchain` at the root of the veloren repository). I'm not familiar with the nix packaging system at all so this might not help, but I thought I'd add it anyways ;)
> 
> @TomaSajt


Unfortunate... thanks for the info
AFAIK nixpkgs itself only provides one version of rust, but there are external nix-based projects packaging different versions, so maybe some external project can package veloren using those versions.



> Considering running Veloren directly is technically unsupported upstream, could we just get Airshipper to build on darwin?

It might be possible, though I'm unfamiliar with how darwin loads libraries exactly. (we can't use the patchelf method, like it is currently being done on linux)
