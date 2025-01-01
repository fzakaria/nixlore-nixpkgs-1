From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.triton: fix torch.compile
Date: Wed, 01 Jan 2025 12:13:49 +0000
Message-ID: <369495.c2566983495@nixpkgs.nixlore.dev>
In-Reply-To: <369495@nixpkgs.nixlore.dev>
References: <369495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369495#issuecomment-2566983495
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Shouldn't the .so path just be patched in?
> 
> `libcuda.so` is provided by the driver and the location is dependent on the host OS. I could patch the file so it always considers the location NixOS makes the library available, but that won't help non-NixOS systems.

This may not be a problem; I tried again without exporting it and seems to find it fine.

@SomeoneSerge would you be able to verify it's a non-issue?
