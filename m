From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: drop
Date: Sat, 29 Mar 2025 20:03:14 +0000
Message-ID: <394012.c2764223631@nixpkgs.nixlore.dev>
In-Reply-To: <394012@nixpkgs.nixlore.dev>
References: <394012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394012#issuecomment-2764223631
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it’s a breaking change, it’s just that anything we do other than shipping Rust 1.84 as the default is going to be a breaking change. Since we want people on `fetchCargoVendor` anyway, it makes sense to break it like this. Hopefully `importCargoLock` will be sufficient fallback for as‐yet‐unimplemented features?
